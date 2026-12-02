from types import SimpleNamespace
from unittest.mock import MagicMock
from unittest.mock import Mock
from unittest.mock import patch

import pytest

from dbt_platform_helper.domain.update_alb_rules import UpdateALBRules
from dbt_platform_helper.platform_exception import PlatformException
from dbt_platform_helper.providers.load_balancers import LoadBalancerNotFoundException

APPLICATION = "test-application"
ENVIRONMENT = "development"
PUBLIC_LISTENER_ARN = "public-listener-arn"
INTERNAL_LISTENER_ARN = "internal-listener-arn"
PUBLIC_TG_ARN = "web-tg-arn"
INTERNAL_TG_ARN = "web-itg-arn"


def _target_group(arn, load_balancer_type=None):
    tags = {
        "application": APPLICATION,
        "environment": ENVIRONMENT,
        "managed-by": "DBT Platform - Service Terraform",
        "service": "web",
    }
    if load_balancer_type:
        tags["load-balancer-type"] = load_balancer_type
    return {"TargetGroupArn": arn, "TargetGroupName": arn, "Tags": tags}


def _web_service():
    return SimpleNamespace(
        name="web",
        type="Load Balanced Web Service",
        http=SimpleNamespace(path="/", alias=["web.example.com"], additional_rules=None),
    )


def _update_alb_rules(load_balancer, internal_alb_exists=True):
    def get_https_listener(app, env, scheme="internet-facing"):
        if scheme == "internet-facing":
            return PUBLIC_LISTENER_ARN
        if internal_alb_exists:
            return INTERNAL_LISTENER_ARN
        raise LoadBalancerNotFoundException(app, env)

    load_balancer.get_https_listener_for_application.side_effect = get_https_listener
    load_balancer.get_rules_with_tags_by_listener_arn.return_value = []
    load_balancer.get_target_groups_with_tags.return_value = [
        _target_group(PUBLIC_TG_ARN),
        _target_group(INTERNAL_TG_ARN, load_balancer_type="internal"),
    ]

    created_rule_count = iter(range(100))
    load_balancer.create_rule.side_effect = lambda listener_arn, *args, **kwargs: {
        "Rules": [{"RuleArn": f"{listener_arn}-rule-{next(created_rule_count)}", "Priority": "1"}]
    }

    config_provider = Mock()
    config_provider.get_enriched_config.return_value = {
        "application": APPLICATION,
        "environments": {ENVIRONMENT: {"service-deployment-mode": "platform"}},
    }

    return UpdateALBRules(
        session=Mock(),
        config_provider=config_provider,
        io=MagicMock(),
        load_application=Mock(return_value=SimpleNamespace(name=APPLICATION)),
        load_balancer_p=Mock(return_value=load_balancer),
    )


@patch("dbt_platform_helper.domain.update_alb_rules.ServiceManager")
def test_creates_rules_on_public_and_internal_listeners(mock_service_manager):
    mock_service_manager.return_value.get_service_models.return_value = [_web_service()]
    load_balancer = Mock()

    _update_alb_rules(load_balancer).update_alb_rules(ENVIRONMENT)

    rules_by_listener = {
        call.args[0]: call.args[1][0]["TargetGroupArn"]
        for call in load_balancer.create_rule.call_args_list
    }
    assert rules_by_listener == {
        PUBLIC_LISTENER_ARN: PUBLIC_TG_ARN,
        INTERNAL_LISTENER_ARN: INTERNAL_TG_ARN,
    }


@patch("dbt_platform_helper.domain.update_alb_rules.ServiceManager")
def test_skips_internal_listener_when_no_internal_alb(mock_service_manager):
    mock_service_manager.return_value.get_service_models.return_value = [_web_service()]
    load_balancer = Mock()

    _update_alb_rules(load_balancer, internal_alb_exists=False).update_alb_rules(ENVIRONMENT)

    assert [call.args[0] for call in load_balancer.create_rule.call_args_list] == [
        PUBLIC_LISTENER_ARN
    ]
    assert load_balancer.create_rule.call_args.args[1][0]["TargetGroupArn"] == PUBLIC_TG_ARN


@patch("dbt_platform_helper.domain.update_alb_rules.ServiceManager")
def test_raises_when_no_public_alb(mock_service_manager):
    mock_service_manager.return_value.get_service_models.return_value = [_web_service()]
    load_balancer = Mock()
    update_alb_rules = _update_alb_rules(load_balancer)
    load_balancer.get_https_listener_for_application.side_effect = LoadBalancerNotFoundException(
        APPLICATION, ENVIRONMENT
    )

    with pytest.raises(LoadBalancerNotFoundException):
        update_alb_rules.update_alb_rules(ENVIRONMENT)


@patch("dbt_platform_helper.domain.update_alb_rules.ServiceManager")
def test_rolls_back_both_listeners_when_internal_listener_fails(mock_service_manager):
    mock_service_manager.return_value.get_service_models.return_value = [_web_service()]
    load_balancer = Mock()
    update_alb_rules = _update_alb_rules(load_balancer)

    def create_rule(listener_arn, *args, **kwargs):
        if listener_arn == INTERNAL_LISTENER_ARN:
            raise Exception("internal listener failure")
        return {"Rules": [{"RuleArn": "public-rule", "Priority": "10000"}]}

    load_balancer.create_rule.side_effect = create_rule

    with pytest.raises(PlatformException, match="Rule update failed and rolled back"):
        update_alb_rules.update_alb_rules(ENVIRONMENT)

    load_balancer.delete_listener_rule_by_resource_arn.assert_called_once_with("public-rule")


def test_target_groups_are_mapped_by_load_balancer_type():
    load_balancer = Mock()
    update_alb_rules = _update_alb_rules(load_balancer)

    public = update_alb_rules._get_tg_arns_for_platform_services(APPLICATION, ENVIRONMENT)
    internal = update_alb_rules._get_tg_arns_for_platform_services(
        APPLICATION, ENVIRONMENT, target_group_type="internal"
    )

    assert public == {"web": PUBLIC_TG_ARN}
    assert internal == {"web": INTERNAL_TG_ARN}
