from unittest.mock import Mock
from unittest.mock import patch

import boto3
import pytest
from botocore.exceptions import ClientError
from moto import mock_aws

from dbt_platform_helper.providers.aws.exceptions import CreateTaskTimeoutException
from dbt_platform_helper.providers.copilot import connect_to_addon_client_task
from dbt_platform_helper.providers.copilot import create_addon_client_task
from dbt_platform_helper.providers.copilot import create_postgres_admin_task
from dbt_platform_helper.providers.secrets import SecretNotFoundException
from tests.platform_helper.conftest import NoSuchEntityException
from tests.platform_helper.conftest import expected_connection_secret_name
from tests.platform_helper.conftest import mock_task_name

env = "development"


@mock_aws
@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch(  # Nested function within provider function
    "dbt_platform_helper.providers.secrets.Secrets.get_postgres_connection_data_updated_with_master_secret",
    return_value="connection string",
)
def test_create_postgres_admin_task(mock_get_connection_string, mock_subprocess, mock_application):

    addon_name = "dummy-postgres"
    master_secret_name = (
        f"/copilot/{mock_application.name}/{env}/secrets/DUMMY_POSTGRES_RDS_MASTER_ARN"
    )
    ssm_client = mock_application.environments[env].session.client("ssm")

    boto3.client("ssm").put_parameter(
        Name=master_secret_name, Value="master-secret-arn", Type="String"
    )

    create_postgres_admin_task(
        ssm_client,
        mock_application,
        addon_name,
        "postgres",
        env,
        "POSTGRES_SECRET_NAME",
        "test-task",
    )

    mock_get_connection_string.assert_called_once_with(
        "POSTGRES_SECRET_NAME_READ_ONLY_USER",
        "master-secret-arn",
    )

    mock_subprocess.run.assert_called_once_with(
        [
            "copilot",
            "task",
            "run",
            "--app",
            mock_application.name,
            "--env",
            env,
            "--task-group-name",
            "test-task",
            "--image",
            "public.ecr.aws/uktrade/tunnel:postgres",
            "--env-vars",
            'CONNECTION_SECRET="connection string"',
            "--cpu",
            "2048",
            "--memory",
            "4096",
            "--platform-os",
            "linux",
            "--platform-arch",
            "arm64",
        ],
        check=True,
    )


@pytest.mark.parametrize(
    "access",
    [
        "read",
        "write",
        "admin",
    ],
)
@pytest.mark.parametrize(
    "addon_type, addon_name",
    [
        ("redis", "custom-name-redis"),
        ("opensearch", "custom-name-opensearch"),
    ],
)
@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch(
    "dbt_platform_helper.providers.secrets.Secrets.get_connection_secret_arn",
    return_value="test-arn",
)
def test_create_redis_or_opensearch_addon_client_task(
    get_connection_secret_arn,
    mock_subprocess,
    access,
    addon_type,
    addon_name,
):
    """Test that, given app, env and permissions, create_addon_client_task calls
    get_connection_secret_arn with the default secret name and subsequently
    subprocess.run with the correct secret ARN and execution role."""

    mock_application = Mock()
    mock_application.name = "test-application"
    mock_application.environments = {"development": Mock()}

    task_name = mock_task_name(addon_name)

    iam_client = mock_application.environments[env].session.client("iam")
    ssm_client = mock_application.environments[env].session.client("ssm")

    create_addon_client_task(
        iam_client,
        ssm_client,
        mock_application,
        env,
        addon_type,
        addon_name,
        task_name,
        access,
    )

    mock_subprocess.run.assert_called()
    mock_subprocess.run.assert_called_once_with(
        [
            "copilot",
            "task",
            "run",
            "--app",
            "test-application",
            "--env",
            env,
            "--task-group-name",
            task_name,
            "--execution-role",
            f"{addon_name}-{mock_application.name}-{env}-conduitEcsTask",
            "--image",
            f"public.ecr.aws/uktrade/tunnel:{addon_type}",
            "--secrets",
            "CONNECTION_SECRET=test-arn",
            "--cpu",
            "2048",
            "--memory",
            "4096",
            "--platform-os",
            "linux",
            "--platform-arch",
            "arm64",
        ],
        check=True,
    )


@pytest.mark.parametrize(
    "access",
    [
        "read",
        "write",
    ],
)
@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch(
    "dbt_platform_helper.providers.secrets.Secrets.get_connection_secret_arn",
    return_value="test-arn",
)
def test_create_postgres_addon_client_task(
    get_connection_secret_arn,
    mock_subprocess,
    access,
):

    addon_name = "custom-name-postgres"
    addon_type = "postgres"

    mock_application = Mock()
    mock_application.name = "test-application"
    mock_application.environments = {"development": Mock()}
    task_name = mock_task_name(addon_name)

    iam_client = mock_application.environments[env].session.client("iam")
    ssm_client = mock_application.environments[env].session.client("ssm")

    create_addon_client_task(
        iam_client,
        ssm_client,
        mock_application,
        env,
        "postgres",
        addon_name,
        task_name,
        access,
    )

    secret_name = expected_connection_secret_name(mock_application, addon_type, addon_name, access)
    get_connection_secret_arn.assert_called_once_with(secret_name)
    mock_subprocess.run.assert_called()
    mock_subprocess.run.assert_called_once_with(
        [
            "copilot",
            "task",
            "run",
            "--app",
            "test-application",
            "--env",
            env,
            "--task-group-name",
            task_name,
            "--execution-role",
            f"{addon_name}-{mock_application.name}-{env}-conduitEcsTask",
            "--image",
            f"public.ecr.aws/uktrade/tunnel:{addon_type}",
            "--secrets",
            "CONNECTION_SECRET=test-arn",
            "--cpu",
            "2048",
            "--memory",
            "4096",
            "--platform-os",
            "linux",
            "--platform-arch",
            "arm64",
        ],
        check=True,
    )


@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch("dbt_platform_helper.providers.copilot.create_postgres_admin_task")
def test_create_postgres_addon_client_task_admin(
    mock_create_postgres_admin_task,
    mock_subprocess,
    mock_application,
):

    addon_name = "custom-name-postgres"
    task_name = mock_task_name(addon_name)

    iam_client = mock_application.environments[env].session.client("iam")
    ssm_client = mock_application.environments[env].session.client("ssm")
    create_addon_client_task(
        iam_client,
        ssm_client,
        mock_application,
        env,
        "postgres",
        addon_name,
        task_name,
        "admin",
    )
    secret_name = expected_connection_secret_name(mock_application, "postgres", addon_name, "admin")

    mock_create_postgres_admin_task.assert_called_once_with(
        ssm_client,
        mock_application,
        addon_name,
        "postgres",
        env,
        secret_name,
        task_name,
    )


@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch(
    "dbt_platform_helper.providers.secrets.Secrets.get_connection_secret_arn",
    return_value="test-arn",
)
def test_create_addon_client_task_does_not_add_execution_role_if_role_not_found(
    get_connection_secret_arn,
    mock_subprocess,
    mock_application,
):
    """Test that, given app, env and permissions, create_addon_client_task calls
    get_connection_secret_arn with the default secret name and subsequently
    subprocess.run with the correct secret ARN but no execution role."""

    addon_name = "postgres"
    addon_type = "custom-name-postgres"
    access = "read"

    mock_application.environments[env] = Mock()
    mock_application.environments[env].session.client.return_value = Mock()
    mock_application.environments[env].session.client.return_value.get_role.side_effect = (
        NoSuchEntityException()
    )
    task_name = mock_task_name(addon_name)

    ssm_client = mock_application.environments[env].session.client("ssm")

    create_addon_client_task(
        mock_application.environments[env].session.client("iam"),
        ssm_client,
        mock_application,
        env,
        addon_type,
        addon_name,
        task_name,
        access,
    )

    secret_name = expected_connection_secret_name(mock_application, addon_type, addon_name, access)
    get_connection_secret_arn.assert_called_once_with(secret_name)

    mock_subprocess.run.assert_called_once_with(
        [
            "copilot",
            "task",
            "run",
            "--app",
            "test-application",
            "--env",
            env,
            "--task-group-name",
            task_name,
            "--image",
            f"public.ecr.aws/uktrade/tunnel:{addon_type}",
            "--secrets",
            "CONNECTION_SECRET=test-arn",
            "--cpu",
            "2048",
            "--memory",
            "4096",
            "--platform-os",
            "linux",
            "--platform-arch",
            "arm64",
        ],
        check=True,
    )


@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch("dbt_platform_helper.commands.copilot.click.secho")
def test_create_addon_client_task_abort_with_message_on_other_exceptions(
    mock_secho,
    mock_subprocess,
    mock_application,
):
    """Test that if an unexpected ClientError is throw when trying to get the
    execution role, create_addon_client_task aborts with a message."""

    addon_name = "postgres"
    addon_type = "custom-name-postgres"
    access = "read"

    mock_application.environments[env] = Mock()
    mock_application.environments[env].session.client.return_value = Mock()
    mock_application.environments[env].session.client.return_value.get_role.side_effect = (
        ClientError(
            operation_name="something_else",
            error_response={"Error": {"Message": "Something went wrong"}},
        )
    )
    task_name = mock_task_name(addon_name)
    iam_client = mock_application.environments[env].session.client("iam")
    ssm_client = mock_application.environments[env].session.client("ssm")

    with pytest.raises(SystemExit) as exc_info:
        create_addon_client_task(
            iam_client,
            ssm_client,
            mock_application,
            env,
            addon_type,
            addon_name,
            task_name,
            access,
        )

    assert exc_info.value.code == 1
    assert mock_secho.call_count > 0
    assert (
        mock_secho.call_args[0][0]
        == f"Error: cannot obtain Role {addon_name}-{mock_application.name}-{env}-conduitEcsTask: Something went wrong"
    )


@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch("dbt_platform_helper.providers.secrets.Secrets.get_connection_secret_arn")
def test_create_addon_client_task_when_no_secret_found(get_connection_secret_arn, mock_subprocess):
    """Test that, given app, environment and secret name strings,
    create_addon_client_task raises a NoConnectionSecretError and does not call
    subprocess.run."""

    mock_application = Mock()
    mock_application.name = "test-application"
    mock_application.environments = {"development": Mock()}

    iam_client = mock_application.environments[env].session.client("iam")
    ssm_client = mock_application.environments[env].session.client("ssm")

    get_connection_secret_arn.side_effect = SecretNotFoundException(
        "/copilot/test-application/development/secrets/named-postgres"
    )

    with pytest.raises(SecretNotFoundException):
        create_addon_client_task(
            iam_client,
            ssm_client,
            mock_application,
            env,
            "postgres",
            "named-postgres",
            mock_task_name("named-postgres"),
            "read",
        )

        mock_subprocess.run.assert_not_called()


@pytest.mark.parametrize(
    "addon_type",
    ["postgres", "redis", "opensearch"],
)
@patch("dbt_platform_helper.providers.copilot.subprocess")
def test_connect_to_addon_client_task(mock_subprocess, addon_type, mock_application):
    """
    Test that, given app, env, ECS cluster ARN and addon type,
    connect_to_addon_client_task calls addon_client_is_running with cluster ARN
    and addon type.

    It then subsequently calls subprocess.run with the correct app, env and
    addon type.
    """

    task_name = mock_task_name(addon_type)
    ecs_client = mock_application.environments[env].session.client("ecs")

    addon_client_is_running = Mock(return_value=True)

    connect_to_addon_client_task(
        ecs_client,
        mock_application.name,
        env,
        "test-arn",
        task_name,
        addon_client_is_running,
    )

    addon_client_is_running.assert_called_once_with(ecs_client, "test-arn", task_name)
    mock_subprocess.run.assert_called_once_with(
        [
            "copilot",
            "task",
            "exec",
            "--app",
            "test-application",
            "--env",
            env,
            "--name",
            task_name,
            "--command",
            "bash",
        ],
        check=True,
    )


@pytest.mark.parametrize(
    "addon_type",
    ["postgres", "redis", "opensearch"],
)
@patch("dbt_platform_helper.providers.copilot.subprocess")
@patch("time.sleep", return_value=None)
def test_connect_to_addon_client_task_with_timeout_reached_throws_exception(
    sleep, mock_subprocess, addon_type, mock_application
):
    """Test that, given app, env, ECS cluster ARN and addon type, when the
    client agent fails to start, connect_to_addon_client_task calls
    addon_client_is_running with cluster ARN and addon type 15 times, but does
    not call subprocess.run."""

    task_name = mock_task_name(addon_type)
    ecs_client = mock_application.environments[env].session.client("ecs")

    get_ecs_task_arns = Mock(return_value=[])

    with pytest.raises(CreateTaskTimeoutException):
        connect_to_addon_client_task(
            ecs_client,
            mock_application,
            env,
            "test-arn",
            task_name,
            get_ecs_task_arns=get_ecs_task_arns,
        )

    get_ecs_task_arns.assert_called_with(ecs_client, "test-arn", task_name)
    assert get_ecs_task_arns.call_count == 15
    mock_subprocess.run.assert_not_called()
