import os
from unittest.mock import MagicMock
from unittest.mock import patch

from handler import handler

TEST_ENVIRONMENT = {
    "APPLICATION": "myapp",
    "ENVIRONMENT": "myenv",
    "LISTENER_ARN": "arn:aws:elasticloadbalancing:us-west-2:187416307283:listener/app/alb/8e4497da625e2d8a/9ab28ade35828f96",
    "INTERNAL_LISTENER_ARN": "arn:aws:elasticloadbalancing:us-west-2:187416307283:listener/app/internal-alb/1a2b3c4d5e6f7a8b/0c9d8e7f6a5b4c3d",
}


@patch.dict(os.environ, TEST_ENVIRONMENT, clear=True)
@patch("handler.DummyRuleManager")
class TestHandler:
    def test_create_a_service_dummy_rule(self, rule_manager_mock):
        service_name = "myservice"
        target_group = "target:group"
        event = {
            "ServiceName": service_name,
            "TargetGroup": target_group,
            "Lifecycle": {
                "action": "create",
                "prev_input": None,
            },
        }

        rule_manager_mock_instance = MagicMock()
        rule_manager_mock.return_value = rule_manager_mock_instance
        handler(event, None)

        rule_manager_mock_instance.create_dummy_rule.assert_called_with("target:group", "myservice")
        rule_manager_mock_instance.delete_dummy_rule.assert_not_called()

    def test_update_a_service_dummy_rule_without_a_change(self, rule_manager_mock):
        service_name = "myservice"
        target_group = "target:group"
        event = {
            "ServiceName": service_name,
            "TargetGroup": target_group,
            "Lifecycle": {
                "action": "update",
                "prev_input": {
                    "ServiceName": service_name,
                    "TargetGroup": target_group,
                },
            },
        }

        rule_manager_mock_instance = MagicMock()
        rule_manager_mock.return_value = rule_manager_mock_instance
        handler(event, None)

        rule_manager_mock_instance.create_dummy_rule.assert_not_called()
        rule_manager_mock_instance.delete_dummy_rule.assert_not_called()

    def test_update_a_service_dummy_rule_with_a_change(self, rule_manager_mock):
        service_name = "myservice"
        target_group = "target:group"
        event = {
            "ServiceName": service_name,
            "TargetGroup": target_group,
            "Lifecycle": {
                "action": "update",
                "prev_input": {
                    "ServiceName": service_name,
                    "TargetGroup": "target:group:old",
                },
            },
        }

        rule_manager_mock_instance = MagicMock()
        rule_manager_mock.return_value = rule_manager_mock_instance
        handler(event, None)

        rule_manager_mock_instance.create_dummy_rule.assert_called_with("target:group", "myservice")
        rule_manager_mock_instance.delete_dummy_rule.assert_called_with("myservice")

    def test_delete_a_service_dummy_rule(self, rule_manager_mock):
        service_name = "myservice"
        target_group = "target:group"
        event = {
            "ServiceName": service_name,
            "TargetGroup": target_group,
            "Lifecycle": {
                "action": "delete",
                "prev_input": {
                    "ServiceName": service_name,
                    "TargetGroup": target_group,
                },
            },
        }

        rule_manager_mock_instance = MagicMock()
        rule_manager_mock.return_value = rule_manager_mock_instance
        handler(event, None)

        rule_manager_mock_instance.create_dummy_rule.assert_not_called()
        rule_manager_mock_instance.delete_dummy_rule.assert_called_with("myservice")


def _create_event(listener=None):
    event = {
        "ServiceName": "myservice",
        "TargetGroup": "target:group",
        "Lifecycle": {"action": "create", "prev_input": None},
    }
    if listener is not None:
        event["Listener"] = listener
    return event


@patch.dict(os.environ, TEST_ENVIRONMENT, clear=True)
@patch("handler.DummyRuleManager")
class TestHandlerListenerSelection:
    def test_defaults_to_public_listener_when_listener_not_set(self, rule_manager_mock):
        handler(_create_event(), None)

        assert (
            rule_manager_mock.call_args.kwargs["listener_arn"] == TEST_ENVIRONMENT["LISTENER_ARN"]
        )

    def test_uses_internal_listener_when_requested(self, rule_manager_mock):
        handler(_create_event("internal"), None)

        assert (
            rule_manager_mock.call_args.kwargs["listener_arn"]
            == TEST_ENVIRONMENT["INTERNAL_LISTENER_ARN"]
        )
        rule_manager_mock.return_value.create_dummy_rule.assert_called_with(
            "target:group", "myservice"
        )

    def test_skips_when_internal_listener_arn_is_empty(self, rule_manager_mock):
        with patch.dict(os.environ, {"INTERNAL_LISTENER_ARN": ""}):
            result = handler(_create_event("internal"), None)

        rule_manager_mock.assert_not_called()
        assert result["message"] == "no internal listener, skipping"
