# Changelog

## [16.2.1](https://github.com/uktrade/platform-tools/compare/16.2.0...16.2.1) (2026-12-22)


### Dependencies

* Bump slack-sdk from 3.49.0 to 3.51.0 in the minor-and-patch group ([#1762](https://github.com/uktrade/platform-tools/issues/1762)) ([a8d4045](https://github.com/uktrade/platform-tools/commit/a8d4045384078fbf6651300c2decdb90c15746c7))
* Bump the minor-and-patch group across 2 directories with 1 update ([#1767](https://github.com/uktrade/platform-tools/issues/1767)) ([4a280d4](https://github.com/uktrade/platform-tools/commit/4a280d407719e083a29e4eec38e9ad2d9619bd5b))

## [16.2.0](https://github.com/uktrade/platform-tools/compare/16.1.0...16.2.0) (2026-12-16)


### Features

* Support deploying image digests for scheduled jobs (DBTP-3723) ([#1759](https://github.com/uktrade/platform-tools/issues/1759)) ([4004670](https://github.com/uktrade/platform-tools/commit/40046702d7779d9f95c738b900032195540600e0))


### Dependencies

* Bump slack-sdk from 3.48.0 to 3.49.0 in the minor-and-patch group ([#1755](https://github.com/uktrade/platform-tools/issues/1755)) ([8718e67](https://github.com/uktrade/platform-tools/commit/8718e673f0cb556a8ee018eb40715c5dc919daad))

## [16.1.0](https://github.com/uktrade/platform-tools/compare/16.0.1...16.1.0) (2026-12-09)


### Features

* Add SNS and SQS capabilities (DBTP-3447) ([#1687](https://github.com/uktrade/platform-tools/issues/1687)) ([8ee2008](https://github.com/uktrade/platform-tools/commit/8ee20085bc42542ec102a6ba2139ae6626d0490b))


### Bug Fixes

* Remediate critical vulnerabilities found by Datadog Code Security (DBTP-3696) ([#1747](https://github.com/uktrade/platform-tools/issues/1747)) ([d3dddda](https://github.com/uktrade/platform-tools/commit/d3dddda249f974b8db20da5cbfce44630fc42dff))
* Remediate high vulnerabilities found by Datadog Code Security (DBTP-3696) ([#1748](https://github.com/uktrade/platform-tools/issues/1748)) ([253504c](https://github.com/uktrade/platform-tools/commit/253504c258b1427b15adc1b08f44cba566872b23))


### Dependencies

* Bump the minor-and-patch group across 2 directories with 1 update ([#1750](https://github.com/uktrade/platform-tools/issues/1750)) ([5cdb8d6](https://github.com/uktrade/platform-tools/commit/5cdb8d6c3ad2cf7d7698e50e04961769976fb51a))

## [16.0.1](https://github.com/uktrade/platform-tools/compare/16.0.0...16.0.1) (2026-12-07)


### Bug Fixes

* S3 lifecycle versioning error (off-ticket) ([#1751](https://github.com/uktrade/platform-tools/issues/1751)) ([ffcbb63](https://github.com/uktrade/platform-tools/commit/ffcbb635f927c5477230c3a346a8faa93e9fca17))


### Dependencies

* Bump slack-sdk from 3.46.0 to 3.47.0 in the minor-and-patch group ([#1732](https://github.com/uktrade/platform-tools/issues/1732)) ([a22ba7d](https://github.com/uktrade/platform-tools/commit/a22ba7d93e00cfa5ab8401ea41f19fa7a50b8f07))
* Bump the minor-and-patch group across 2 directories with 1 update ([#1742](https://github.com/uktrade/platform-tools/issues/1742)) ([ac01095](https://github.com/uktrade/platform-tools/commit/ac01095dde0667686c52e94d781d1f242b20432c))
* Bump the minor-and-patch group with 3 updates ([#1737](https://github.com/uktrade/platform-tools/issues/1737)) ([86e16d6](https://github.com/uktrade/platform-tools/commit/86e16d6984a71839cdaa4f422c10e749a06c256d))

## [16.0.0](https://github.com/uktrade/platform-tools/compare/15.38.0...16.0.0) (2026-11-18)


### ⚠ BREAKING CHANGES

* Drop support for Python 3.10 (off-ticket) ([#1728](https://github.com/uktrade/platform-tools/issues/1728))

### Features

* Allow injection of environment variables at deploy time (DBTP-3595) ([#1704](https://github.com/uktrade/platform-tools/issues/1704)) ([6dfc294](https://github.com/uktrade/platform-tools/commit/6dfc2942530b659d73f3a6e584a859611fad4db9))
* Codebase build and deploy will error for a migrated codebase (off-ticket) ([#1715](https://github.com/uktrade/platform-tools/issues/1715)) ([5ff2c83](https://github.com/uktrade/platform-tools/commit/5ff2c83ad9f0592d4cbee6bc049b7bab6f86c4fc))
* Drop support for Python 3.10 (off-ticket) ([#1728](https://github.com/uktrade/platform-tools/issues/1728)) ([744e533](https://github.com/uktrade/platform-tools/commit/744e533b71a990bbf14173c3a8c1d1d944582c26))
* Skip VPC origins in origin-verify secret rotation (DBTP-3633) ([#1724](https://github.com/uktrade/platform-tools/issues/1724)) ([ba07571](https://github.com/uktrade/platform-tools/commit/ba075718e11875dd31b1619e3129a664469dc419))
* Store version-tracker value in SSM param description for DataDog (DBTP-3629) ([#1718](https://github.com/uktrade/platform-tools/issues/1718)) ([92e7011](https://github.com/uktrade/platform-tools/commit/92e7011cbe84252f0953f82cd5b75a5b6e186c79))
* Update Opensearch Config Lambda for Audit Logs (DBTP-2049) ([#1653](https://github.com/uktrade/platform-tools/issues/1653)) ([1a82833](https://github.com/uktrade/platform-tools/commit/1a82833fe1d24bf2379ed82ad9bee774d50b14a8))


### Bug Fixes

* Alb maint page fix (DBTP-3473) ([#1720](https://github.com/uktrade/platform-tools/issues/1720)) ([090221e](https://github.com/uktrade/platform-tools/commit/090221e3d711457aeabc5e298fabc247da51f733))
* Ignore AWS-managed tag on ECS cluster resource (off-ticket) ([#1729](https://github.com/uktrade/platform-tools/issues/1729)) ([66afdbe](https://github.com/uktrade/platform-tools/commit/66afdbe96da27b1cda7ba4f42d25bf65ab792dd9))
* Pass the platform-helper version to service terraform (off-ticket) ([#1709](https://github.com/uktrade/platform-tools/issues/1709)) ([86a9624](https://github.com/uktrade/platform-tools/commit/86a96247d07025ebef4fc9affd65e4ad280e62c1))


### Dependencies

* Bump certifi from 2025.8.3 to 2026.10.19 ([#1692](https://github.com/uktrade/platform-tools/issues/1692)) ([048fb27](https://github.com/uktrade/platform-tools/commit/048fb278604f0998ceff666886d597acbbbe1a4b))
* Bump pydantic from 2.13.5 to 2.14.1 in the minor-and-patch group across 1 directory ([#1682](https://github.com/uktrade/platform-tools/issues/1682)) ([7166a50](https://github.com/uktrade/platform-tools/commit/7166a50ffa0a9b202c0df3627d7ec1a04bbdda7f))
* Bump slack-sdk from 3.44.1 to 3.45.0 in the minor-and-patch group across 1 directory ([#1672](https://github.com/uktrade/platform-tools/issues/1672)) ([f5a0a96](https://github.com/uktrade/platform-tools/commit/f5a0a965904d1b74bf949fbd0df0a1e723eabee2))
* Bump the minor-and-patch group across 1 directory with 3 updates ([#1721](https://github.com/uktrade/platform-tools/issues/1721)) ([56bc7ab](https://github.com/uktrade/platform-tools/commit/56bc7abfd67a610468e425f1046da9bf61ee20b9))
* Bump the minor-and-patch group across 2 directories with 1 update ([#1673](https://github.com/uktrade/platform-tools/issues/1673)) ([dfd0a59](https://github.com/uktrade/platform-tools/commit/dfd0a59cd34649081089a892713f9feaaa73bab7))
* Bump the minor-and-patch group across 2 directories with 1 update ([#1726](https://github.com/uktrade/platform-tools/issues/1726)) ([8612c5a](https://github.com/uktrade/platform-tools/commit/8612c5a3f7448ac46263c43aa05c4d70a40c7c36))
* Bump the minor-and-patch group across 3 directories with 1 update ([#1684](https://github.com/uktrade/platform-tools/issues/1684)) ([088a42b](https://github.com/uktrade/platform-tools/commit/088a42be6d9c4783f2544777bd563bc2cfc5ada7))
* Bump urllib3 from 2.7.0 to 2.8.0 ([#1670](https://github.com/uktrade/platform-tools/issues/1670)) ([ddec42c](https://github.com/uktrade/platform-tools/commit/ddec42c6a9af8d0ed459bce271ff8681ea89451f))

## [15.38.0](https://github.com/uktrade/platform-tools/compare/15.37.0...15.38.0) (2026-10-14)


### Features

* Optional config to add GuardDuty protection to S3 (DBTP-3443) ([#1659](https://github.com/uktrade/platform-tools/issues/1659)) ([4188b15](https://github.com/uktrade/platform-tools/commit/4188b15738c77be6b3191fac9256139cf2a59c79))


### Bug Fixes

* Disable webhook PR approval (off-ticket) ([#1663](https://github.com/uktrade/platform-tools/issues/1663)) ([ab42198](https://github.com/uktrade/platform-tools/commit/ab42198a973958fc981a9ff4f0d2d92a4d18131b))
* Give env pipeline role permissions for GuardDuty (DBTP-3443) ([#1678](https://github.com/uktrade/platform-tools/issues/1678)) ([b8f361f](https://github.com/uktrade/platform-tools/commit/b8f361fcf4a510e18fb960051d0be90023972ceb))


### Dependencies

* Bump psycopg2-binary from 2.9.12 to 2.9.13 in the minor-and-patch group across 1 directory ([#1660](https://github.com/uktrade/platform-tools/issues/1660)) ([e3ffaee](https://github.com/uktrade/platform-tools/commit/e3ffaee072e86d8b2052acea3e25cbc0c9291ae2))
* Bump the minor-and-patch group across 3 directories with 1 update ([#1662](https://github.com/uktrade/platform-tools/issues/1662)) ([c6c3d68](https://github.com/uktrade/platform-tools/commit/c6c3d68e812f5a2d724360fcad2b264dc27af5f6))

## [15.37.0](https://github.com/uktrade/platform-tools/compare/15.36.0...15.37.0) (2026-09-14)


### Features

* Remove CDN SANs from ALB certificate (DBTP-3267) ([#1631](https://github.com/uktrade/platform-tools/issues/1631)) ([799e09a](https://github.com/uktrade/platform-tools/commit/799e09aecdb183497dff115b3a9e8f75bd67b458))
* Remove old IAM role (DBTP-3408) ([#1655](https://github.com/uktrade/platform-tools/issues/1655)) ([cc2befa](https://github.com/uktrade/platform-tools/commit/cc2befad24b7c93d118f9b0c271f7a02bda044ea))
* Swap terraform state lock location from dynamodb to s3 (DBTP-2286) ([#1650](https://github.com/uktrade/platform-tools/issues/1650)) ([7be197f](https://github.com/uktrade/platform-tools/commit/7be197fd06964e2bb839d7087fafdafebe10b3e9))
* Use new bucket for production ALB logs (SR-2696) ([#1649](https://github.com/uktrade/platform-tools/issues/1649)) ([dc1f987](https://github.com/uktrade/platform-tools/commit/dc1f9872090c485456f89b662a6e48caebaaeb85))


### Dependencies

* Bump slack-sdk from 3.44.0 to 3.44.1 in the minor-and-patch group ([#1656](https://github.com/uktrade/platform-tools/issues/1656)) ([8e9f78d](https://github.com/uktrade/platform-tools/commit/8e9f78dbe28fcf3d65d85286eec277a686cc97dd))
* Bump the minor-and-patch group across 3 directories with 1 update ([#1638](https://github.com/uktrade/platform-tools/issues/1638)) ([241b37e](https://github.com/uktrade/platform-tools/commit/241b37e4f571665451b75d07c69f52a327c64c22))
* Bump the minor-and-patch group across 3 directories with 1 update ([#1658](https://github.com/uktrade/platform-tools/issues/1658)) ([2742d48](https://github.com/uktrade/platform-tools/commit/2742d4869905f7eaf6d0d5d953485f522f5e7d21))
* Bump the minor-and-patch group with 3 updates ([#1652](https://github.com/uktrade/platform-tools/issues/1652)) ([e2bed8c](https://github.com/uktrade/platform-tools/commit/e2bed8c23f180468bd4586f2cc73eb2a2ae1f79e))

## [15.36.0](https://github.com/uktrade/platform-tools/compare/15.35.1...15.36.0) (2026-09-03)


### Features

* Restrict ECR repository resource-based policy based on pipeline mode (DBTP-3170) ([#1625](https://github.com/uktrade/platform-tools/issues/1625)) ([1646f43](https://github.com/uktrade/platform-tools/commit/1646f439b929f3d751ba7a33856a2b0d17869f60))
* Update Opensearch Config Lambda for Audit Logs (DBTP-2049) ([#1619](https://github.com/uktrade/platform-tools/issues/1619)) ([5b12a74](https://github.com/uktrade/platform-tools/commit/5b12a745f60006b42384deb99b64af84a7ef2caf))


### Bug Fixes

* Add GetParametersByPath needed for scheduled job codebuild permissions (Off-ticket) ([#1644](https://github.com/uktrade/platform-tools/issues/1644)) ([8b23a57](https://github.com/uktrade/platform-tools/commit/8b23a57e5d1980abf0d99d1e181b085482b0ea43))
* Maintenance page target group lookup - ensure always selects the correct rules to update (Off-ticket) ([#1639](https://github.com/uktrade/platform-tools/issues/1639)) ([06fc9d5](https://github.com/uktrade/platform-tools/commit/06fc9d53b5b6687fdbbcfcf2fdca12f61d728b14))
* Prevent deploy-image-tools build from failing (off-ticket) ([#1642](https://github.com/uktrade/platform-tools/issues/1642)) ([261e0b0](https://github.com/uktrade/platform-tools/commit/261e0b0796bbd01db5f497bc23ec196a9956d911))

## [15.35.1](https://github.com/uktrade/platform-tools/compare/15.35.0...15.35.1) (2026-09-01)


### Bug Fixes

* Ignore pre/post deploy depending on pipeline_mode (off-ticket) ([#1640](https://github.com/uktrade/platform-tools/issues/1640)) ([148e166](https://github.com/uktrade/platform-tools/commit/148e1668d437535a8ac9cb865268912b5a0b56d4))

## [15.35.0](https://github.com/uktrade/platform-tools/compare/15.34.1...15.35.0) (2026-08-28)


### Features

* Allow overriding the default key policy for statefile-backend (SR-4918) ([#1608](https://github.com/uktrade/platform-tools/issues/1608)) ([09d7c14](https://github.com/uktrade/platform-tools/commit/09d7c142f0ac5bb3ae414843408f8d6dc494fb8d))
* Grant permissions to GHA roles for KMS key management (SR-4918) ([#1620](https://github.com/uktrade/platform-tools/issues/1620)) ([61edaee](https://github.com/uktrade/platform-tools/commit/61edaee02629de3fdee685ff9198f3f9c3ff907b))
* IAM permissions to run scheduled jobs (DBTP-3282) ([#1617](https://github.com/uktrade/platform-tools/issues/1617)) ([5981898](https://github.com/uktrade/platform-tools/commit/59818986b2dcee89a2cd7e78698f6170e7e0a5af))
* Replace dynamodb with s3 for terraform state lock (DBTP-2268) ([#1632](https://github.com/uktrade/platform-tools/issues/1632)) ([48bf7f1](https://github.com/uktrade/platform-tools/commit/48bf7f1f5135ec902acf978d0bf61ef05d2db24d))
* Restrict ECR repository resource-based policy based on pipeline mode (DBTP-3170) ([#1546](https://github.com/uktrade/platform-tools/issues/1546)) ([79cc60e](https://github.com/uktrade/platform-tools/commit/79cc60e089f331f6964d9ed9524d33d9769d7d2d))
* Support inputting either an image digest or an image tag, but never both (DBTP-3150) ([#1623](https://github.com/uktrade/platform-tools/issues/1623)) ([5c2fe06](https://github.com/uktrade/platform-tools/commit/5c2fe06025e6baf4d06d31fac3e17f62a6cca812))
* Update SSL policy for ALB HTTPS listener (DBTP-3171) ([#1626](https://github.com/uktrade/platform-tools/issues/1626)) ([5bfbcac](https://github.com/uktrade/platform-tools/commit/5bfbcacf5bd10f0501bc2395d6691b86ddc14909))
* Use new bucket for non-production ALB logs (SR-2696) ([#1594](https://github.com/uktrade/platform-tools/issues/1594)) ([3edca75](https://github.com/uktrade/platform-tools/commit/3edca758ae7c0be96c21513555f37f1d8016c57f))


### Bug Fixes

* Fix for each in Privatelink Cert Validation (off-ticket) ([#1600](https://github.com/uktrade/platform-tools/issues/1600)) ([7076ce2](https://github.com/uktrade/platform-tools/commit/7076ce25aa6cd1605e19b2e37a21c788bb15b3d6))
* Preserve current ECS desired count during deploy instead of resetting to autoscaling minimum (DBTP-3323) ([#1616](https://github.com/uktrade/platform-tools/issues/1616)) ([e8376fb](https://github.com/uktrade/platform-tools/commit/e8376fba38f42c7c09bb77fb64de6bdc7b29b54f))
* Update lambda layer version to 10 (off-ticket) ([#1636](https://github.com/uktrade/platform-tools/issues/1636)) ([187f555](https://github.com/uktrade/platform-tools/commit/187f55512db57de13b29c8889e380df2b266f737))


### Dependencies

* Bump datadog/datadog in /terraform/datadog ([#1584](https://github.com/uktrade/platform-tools/issues/1584)) ([44e4f2a](https://github.com/uktrade/platform-tools/commit/44e4f2a2e27ddac5aac78fb85fab5658245c3c85))

## [15.34.1](https://github.com/uktrade/platform-tools/compare/15.34.0...15.34.1) (2026-07-29)


### Bug Fixes

* Block v6.57.0 of terraform-provider-aws (off-ticket) ([#1589](https://github.com/uktrade/platform-tools/issues/1589)) ([c8883dd](https://github.com/uktrade/platform-tools/commit/c8883dddf50a24dcca2359e0afc43ae820575699))

## [15.34.0](https://github.com/uktrade/platform-tools/compare/15.33.0...15.34.0) (2026-07-28)


### Features

* Allow codebase pipelines without a list of services (DBTP-3184) ([#1547](https://github.com/uktrade/platform-tools/issues/1547)) ([96f2bba](https://github.com/uktrade/platform-tools/commit/96f2bba232fe8bb36608416a08a94e92eca1e18d))
* Change to support new BYOD CI/CD process (DBTP-3181) ([#1557](https://github.com/uktrade/platform-tools/issues/1557)) ([a44a66a](https://github.com/uktrade/platform-tools/commit/a44a66a07c1738109984bbde58d4f8e35028808a))
* Privatelink Producer module (DBTP-2925) ([#1524](https://github.com/uktrade/platform-tools/issues/1524)) ([1570c46](https://github.com/uktrade/platform-tools/commit/1570c46f27e1124d9160b1a0e18eb350f5e4f75b))
* Privatelink Service Infra (DBTP-2925) ([#1525](https://github.com/uktrade/platform-tools/issues/1525)) ([d08539b](https://github.com/uktrade/platform-tools/commit/d08539b2ff5fd6cb6601fd97ae7197a3ede37fbd))
* Support for custom autoscaling policies (DBTP-2907) ([#1572](https://github.com/uktrade/platform-tools/issues/1572)) ([57e8a0c](https://github.com/uktrade/platform-tools/commit/57e8a0c352c9b468268500ee26efc6794d168a5d))
* Upgrade all remaining Redis caches to Valkey (DBTP-3081) ([#1582](https://github.com/uktrade/platform-tools/issues/1582)) ([dac7513](https://github.com/uktrade/platform-tools/commit/dac751395eea4a6fe9d47754d49c8a085ddbaf8c))


### Bug Fixes

* Enable Paketo image build notifications by default (off-ticket) ([#1577](https://github.com/uktrade/platform-tools/issues/1577)) ([e543c0a](https://github.com/uktrade/platform-tools/commit/e543c0ad62c7ab6d4d1be155e56998e6ff42c9c5))
* Fix CI failures (off-ticket) ([#1575](https://github.com/uktrade/platform-tools/issues/1575)) ([aa047e2](https://github.com/uktrade/platform-tools/commit/aa047e277c2565dd4c5c8c6e044d07bdcb07d97f))
* Fix resource creation order when creating an opensearch extension (off-ticket) ([#1556](https://github.com/uktrade/platform-tools/issues/1556)) ([d92e90b](https://github.com/uktrade/platform-tools/commit/d92e90b5aff4f3f33ca130be3d1c012d36b3d0dc))
* Missing dependency when provisioning service with request scaling (off-ticket) ([#1289](https://github.com/uktrade/platform-tools/issues/1289)) ([5a46937](https://github.com/uktrade/platform-tools/commit/5a46937c4f18c47b551d51475bc1bccd069716c1))


### Dependencies

* Bump click from 8.3.3 to 8.4.1 ([#1531](https://github.com/uktrade/platform-tools/issues/1531)) ([cb433ed](https://github.com/uktrade/platform-tools/commit/cb433eddc9017a7b72a0b47fe46d788c0db4795f))
* Bump click from 8.4.1 to 8.4.2 ([#1543](https://github.com/uktrade/platform-tools/issues/1543)) ([d89077d](https://github.com/uktrade/platform-tools/commit/d89077db4536d2f6704e45651e2c549a0af4e0e3))
* Bump datadog/datadog in /terraform/datadog ([#1522](https://github.com/uktrade/platform-tools/issues/1522)) ([9adc39d](https://github.com/uktrade/platform-tools/commit/9adc39d0aa13604a40f4b3d96f406d0182b53a8f))
* Bump datadog/datadog in /terraform/datadog ([#1549](https://github.com/uktrade/platform-tools/issues/1549)) ([478c44c](https://github.com/uktrade/platform-tools/commit/478c44c05a38a7b006fec4c59d98af0b47822f69))
* Bump prettytable from 3.17.0 to 3.18.0 ([#1537](https://github.com/uktrade/platform-tools/issues/1537)) ([5227003](https://github.com/uktrade/platform-tools/commit/52270035ff927f864db3950843bbb3f3f5e25905))
* Bump requests from 2.33.1 to 2.34.2 ([#1538](https://github.com/uktrade/platform-tools/issues/1538)) ([f3ea681](https://github.com/uktrade/platform-tools/commit/f3ea681742706b0f2751e6478d4fd0f19ee560b1))
* Bump slack-sdk from 3.41.0 to 3.42.0 ([#1532](https://github.com/uktrade/platform-tools/issues/1532)) ([51b2441](https://github.com/uktrade/platform-tools/commit/51b2441de9b599b206511f31f8a02d784b7189dc))
* Bump slack-sdk from 3.42.0 to 3.43.0 ([#1550](https://github.com/uktrade/platform-tools/issues/1550)) ([853a27f](https://github.com/uktrade/platform-tools/commit/853a27ffac84d03704e547d0a73d637aceec9e98))

## [15.33.0](https://github.com/uktrade/platform-tools/compare/15.32.0...15.33.0) (2026-06-25)


### Features

* Add ability to disable AWS CodePipelines (DBTP-3072) ([#1500](https://github.com/uktrade/platform-tools/issues/1500)) ([ecf78e2](https://github.com/uktrade/platform-tools/commit/ecf78e279a7dfe46b74689fd09fa5f84dc67f110))
* Switch Redis 7.1 to Valkey 7.2 in non-great prod (DBTP-3081) ([#1523](https://github.com/uktrade/platform-tools/issues/1523)) ([7817ca4](https://github.com/uktrade/platform-tools/commit/7817ca41640241cbf2c36193b984f3045cdb72be))


### Bug Fixes

* Duplicate resource error when multiple codebases with pre/post deploy stage (Off-ticket) ([#1521](https://github.com/uktrade/platform-tools/issues/1521)) ([78a599f](https://github.com/uktrade/platform-tools/commit/78a599fb83e49f24f6b560d09d320e60a7ea0b8a))


### Dependencies

* Bump datadog/datadog in /terraform/datadog ([#1513](https://github.com/uktrade/platform-tools/issues/1513)) ([304e21a](https://github.com/uktrade/platform-tools/commit/304e21ae68c27984294a34d6d1af83ae2200f284))
* Bump pydantic from 2.13.3 to 2.13.4 ([#1455](https://github.com/uktrade/platform-tools/issues/1455)) ([af99e54](https://github.com/uktrade/platform-tools/commit/af99e54b67e41b8c0c959b44916bed3058f9a8d7))

## [15.32.0](https://github.com/uktrade/platform-tools/compare/15.31.2...15.32.0) (2026-06-18)


### Features

* Deprecate unused CDN-related options from platform config (DBTP-2702) ([#1493](https://github.com/uktrade/platform-tools/issues/1493)) ([0e485ae](https://github.com/uktrade/platform-tools/commit/0e485ae2b325814954069a424d73a746a404c9fb))
* Switch the source of truth for cdn_domain_list (DBTP-2701) ([#1504](https://github.com/uktrade/platform-tools/issues/1504)) ([40f0237](https://github.com/uktrade/platform-tools/commit/40f02378c17003c5be176c03dd9ce85273e8532f))


### Bug Fixes

* Custom codebuild stage permissions for de-copilotted scheduled jobs (DBTP-2384) ([#1517](https://github.com/uktrade/platform-tools/issues/1517)) ([644d5f4](https://github.com/uktrade/platform-tools/commit/644d5f49f66f999d31bb48769ea1110fb9e9931f))
* Handle multi-command entrypoints in migrate command (off-ticket) ([#1497](https://github.com/uktrade/platform-tools/issues/1497)) ([e3157e5](https://github.com/uktrade/platform-tools/commit/e3157e51b3f7b650d53db069ef4e524835603d7c))
* Wait for new PH version to become available on PyPI (off-ticket) ([#1501](https://github.com/uktrade/platform-tools/issues/1501)) ([590341e](https://github.com/uktrade/platform-tools/commit/590341e5e4ac5eec32086ae6d225206f8d7d7de8))

## [15.31.2](https://github.com/uktrade/platform-tools/compare/15.31.1...15.31.2) (2026-06-05)


### Bug Fixes

* Use random string for lambda name (DBTP-2960) ([#1495](https://github.com/uktrade/platform-tools/issues/1495)) ([ce1b5a0](https://github.com/uktrade/platform-tools/commit/ce1b5a0707f68f09fe9f2b36b504b86660d610f8))

## [15.31.1](https://github.com/uktrade/platform-tools/compare/15.31.0...15.31.1) (2026-06-04)


### Bug Fixes

* Increase lambda timeout (DBTP-2960) ([#1491](https://github.com/uktrade/platform-tools/issues/1491)) ([46b16fa](https://github.com/uktrade/platform-tools/commit/46b16fa84eb47802ef18d5e56157112f9d97128d))

## [15.31.0](https://github.com/uktrade/platform-tools/compare/15.30.1...15.31.0) (2026-06-04)


### Features

* Opensearch User creational and config (DBTP-2960) ([#1445](https://github.com/uktrade/platform-tools/issues/1445)) ([310a41b](https://github.com/uktrade/platform-tools/commit/310a41b9f5d74b3c37d0fa2f8a5be00ba13b9dd9))


### Bug Fixes

* Run PyPI release notification script with poetry (off-ticket) ([#1489](https://github.com/uktrade/platform-tools/issues/1489)) ([6b16367](https://github.com/uktrade/platform-tools/commit/6b1636722cfbf2d8e2cf94583880f6b9fdca6563))

## [15.30.1](https://github.com/uktrade/platform-tools/compare/15.30.0...15.30.1) (2026-06-02)


### Bug Fixes

* Disable image build notifications if using GitHub actions (DBTP-3071) ([#1487](https://github.com/uktrade/platform-tools/issues/1487)) ([820e8e9](https://github.com/uktrade/platform-tools/commit/820e8e9e752bd0cd82d06eebbae6d61a895af4dd))
* Internal migrate-job command works without copilot tags (Off-ticket) ([#1483](https://github.com/uktrade/platform-tools/issues/1483)) ([54f77b2](https://github.com/uktrade/platform-tools/commit/54f77b2f1cb15493155cb9f73f8b238a25cbad99))
* Pass the correct PH version when building the platform-deploy-tools image (off-ticket)  ([#1481](https://github.com/uktrade/platform-tools/issues/1481)) ([bc583b8](https://github.com/uktrade/platform-tools/commit/bc583b895b36f0feb40854060e3170408e1c89b1))
* Prevent setting null values in the version tracker SSM parameter (off-ticket) ([#1486](https://github.com/uktrade/platform-tools/issues/1486)) ([9dd76c6](https://github.com/uktrade/platform-tools/commit/9dd76c61f2644e0d89e13472fc1adb49b642bcef))

## [15.30.0](https://github.com/uktrade/platform-tools/compare/15.29.0...15.30.0) (2026-05-28)


### Features

* Build platform-deploy-tools image (DBTP-3051) ([#1475](https://github.com/uktrade/platform-tools/issues/1475)) ([94373c9](https://github.com/uktrade/platform-tools/commit/94373c99ca6ed5a052d2db6ad626e983f39801b1))
* Switch Redis 7.1 to Valkey 7.2 in non-prod (DBTP-2873) ([#1464](https://github.com/uktrade/platform-tools/issues/1464)) ([273744f](https://github.com/uktrade/platform-tools/commit/273744f98fae1ddc96b4fc44901879544d5c868c))


### Bug Fixes

* Add OIDC trust policy for prod deployments (DBTP-3054) ([#1479](https://github.com/uktrade/platform-tools/issues/1479)) ([6582d16](https://github.com/uktrade/platform-tools/commit/6582d162b000041dab04dd6c42de4c7b1f152369))
* CodeBase image builds failing to pull code in rare circumstances (DBTP-2763) ([#1476](https://github.com/uktrade/platform-tools/issues/1476)) ([956585c](https://github.com/uktrade/platform-tools/commit/956585c288228f159085a820f75523b63ccc6a58))
* Prevent IAM role name from exceeding AWS 64-char limit (off-ticket) ([#1474](https://github.com/uktrade/platform-tools/issues/1474)) ([2966b99](https://github.com/uktrade/platform-tools/commit/2966b99bc8c2ee3f1702201cefc37ad23e714336))


### Dependencies

* Bump idna from 3.10 to 3.15 ([#1465](https://github.com/uktrade/platform-tools/issues/1465)) ([bb76a30](https://github.com/uktrade/platform-tools/commit/bb76a30d62726bd97f5ae8175cf95d86642ccae0))

## [15.29.0](https://github.com/uktrade/platform-tools/compare/15.28.0...15.29.0) (2026-05-20)


### Features

* Changes to support scheduled job deployments (DBTP-2844) ([#1450](https://github.com/uktrade/platform-tools/issues/1450)) ([9d24c16](https://github.com/uktrade/platform-tools/commit/9d24c16bbf9c967f3f8f1cb3d6935076d27e4e64))
* Codebase pipeline GitHub auth and vars (DBTP-2806) ([#1435](https://github.com/uktrade/platform-tools/issues/1435)) ([e6c1202](https://github.com/uktrade/platform-tools/commit/e6c12025570095265bc8e005f0fe164a84f78982))
* Platform-helper command `service ls` (DBTP-3023) ([#1452](https://github.com/uktrade/platform-tools/issues/1452)) ([a2532c7](https://github.com/uktrade/platform-tools/commit/a2532c77f75127effae2327933c2854cd2d653a4))
* Platform-helper command to list deployed Scheduled Jobs (DBTP-3023) ([#1449](https://github.com/uktrade/platform-tools/issues/1449)) ([0d7fda7](https://github.com/uktrade/platform-tools/commit/0d7fda7403e8f4ba7555a18aa79981c4f7b4c537))


### Bug Fixes

* CodeBase image builds failing to pull code in rare circumstances (DBTP-2763) ([#1446](https://github.com/uktrade/platform-tools/issues/1446)) ([36022e2](https://github.com/uktrade/platform-tools/commit/36022e23db94410b0a50b875eec0cbf165365206))
* Remove deleted principal from origin-verify secret's IAM policy (DBTP-2268) ([#1462](https://github.com/uktrade/platform-tools/issues/1462)) ([39884ff](https://github.com/uktrade/platform-tools/commit/39884ff4067a550e2fd8339b47ca1b225153532a))


### Dependencies

* Bump urllib3 from 2.6.3 to 2.7.0 ([#1439](https://github.com/uktrade/platform-tools/issues/1439)) ([91805ca](https://github.com/uktrade/platform-tools/commit/91805cac556b4eb1e409f501164d711f8991e3b4))


### Reverts

* CodeBase image builds failing to pull code in rare circumstances (DBTP-2763) ([#1466](https://github.com/uktrade/platform-tools/issues/1466)) ([2ad0ec1](https://github.com/uktrade/platform-tools/commit/2ad0ec1cd8309377c76feb6e1645be1ad67c5c45))

## [15.28.0](https://github.com/uktrade/platform-tools/compare/15.27.0...15.28.0) (2026-05-12)


### Features

* Add terraform module for Scheduled Job (DBTP-2843) ([#1385](https://github.com/uktrade/platform-tools/issues/1385)) ([bd1fe8e](https://github.com/uktrade/platform-tools/commit/bd1fe8ee430a38da41f7aa4bad47f64657cfbf5d))
* Added new property use_github_actions to codebase-pipeline (DBTP-2807) ([#1387](https://github.com/uktrade/platform-tools/issues/1387)) ([3cae7aa](https://github.com/uktrade/platform-tools/commit/3cae7aae188de2b6d042e6900bd89444ea64e743))
* Internal migrate job command (DBTP-2985) ([#1433](https://github.com/uktrade/platform-tools/issues/1433)) ([25d6da3](https://github.com/uktrade/platform-tools/commit/25d6da3e5d70b4dc02a46260da1dd097e4225faf))
* New Terraform module for tracking the version of deployed infra (DBTP-2542) ([#1398](https://github.com/uktrade/platform-tools/issues/1398)) ([0535d1b](https://github.com/uktrade/platform-tools/commit/0535d1b4e46528b70e6f772f64c6735a8ad67c5d))
* Remove dead code for managing CDNs (DBTP-2774) ([#1388](https://github.com/uktrade/platform-tools/issues/1388)) ([033f3cd](https://github.com/uktrade/platform-tools/commit/033f3cde6f53bb10c6bce1fb7798229dda9f4b01))
* Replacement for copilot job run  (DBTP-2848) ([#1394](https://github.com/uktrade/platform-tools/issues/1394)) ([cb363aa](https://github.com/uktrade/platform-tools/commit/cb363aa537177c4f165f5e116aef92beed8d5ca5))
* Use new restricted roles for ALB/CDN secret rotation (DBTP-2964) ([#1420](https://github.com/uktrade/platform-tools/issues/1420)) ([af72f48](https://github.com/uktrade/platform-tools/commit/af72f487830132510de1483bc5accce93f57caa2))
* Use new restricted roles for managing ALB DNS records + invalidating caches (DBTP-2268) ([#1391](https://github.com/uktrade/platform-tools/issues/1391)) ([6d8ce6c](https://github.com/uktrade/platform-tools/commit/6d8ce6c95bec35801a63bed04fcc20381e612191))
* Validate cdn_domains_list matches platform-public-ingress (DBTP-2936) ([#1393](https://github.com/uktrade/platform-tools/issues/1393)) ([a97c081](https://github.com/uktrade/platform-tools/commit/a97c0819cfbc611786329d44a5d2bdf0a7511698))


### Bug Fixes

* Add ability to handle rate() schedule expressions (DBTP-2843) ([#1434](https://github.com/uktrade/platform-tools/issues/1434)) ([cb6622c](https://github.com/uktrade/platform-tools/commit/cb6622c8f7292432e6a423d1a69dfadef23dc840))
* Add missing IAM permission to allow update of IAM policy versions (off-ticket) ([#1438](https://github.com/uktrade/platform-tools/issues/1438)) ([de39eba](https://github.com/uktrade/platform-tools/commit/de39eba3c0ce7008120fcb67af97e4637646d1a3))
* Bug in secrets copy & create commands for apps without prod environment (DBTP-3000) ([#1432](https://github.com/uktrade/platform-tools/issues/1432)) ([3d9d60b](https://github.com/uktrade/platform-tools/commit/3d9d60bc69cf2c6ce7a83d3eada9271eecc6e6ec))
* Prevent type error if app has no codebase pipeline repos (off-ticket) ([#1397](https://github.com/uktrade/platform-tools/issues/1397)) ([8e15b16](https://github.com/uktrade/platform-tools/commit/8e15b1693d7521d26301b105e645b174cfe68bea))


### Dependencies

* Bump click from 8.3.2 to 8.3.3 ([#1422](https://github.com/uktrade/platform-tools/issues/1422)) ([7de24eb](https://github.com/uktrade/platform-tools/commit/7de24eb46e03fb0880c329762d6acb24e6907572))
* Bump pydantic from 2.11.7 to 2.13.3 ([#1412](https://github.com/uktrade/platform-tools/issues/1412)) ([0a16f3f](https://github.com/uktrade/platform-tools/commit/0a16f3fb269bc39491834fc5bf59414d3d193834))


### Documentation

* Update release-pr-template.md (off-ticket) ([#1418](https://github.com/uktrade/platform-tools/issues/1418)) ([0ae58d5](https://github.com/uktrade/platform-tools/commit/0ae58d5f2b27f982ed4be575af9134c428624e90))

## [15.27.0](https://github.com/uktrade/platform-tools/compare/15.26.0...15.27.0) (2026-04-30)


### Features

* Build deploy image after pypi publish (DBTP-2795) ([#1384](https://github.com/uktrade/platform-tools/issues/1384)) ([f5a3abb](https://github.com/uktrade/platform-tools/commit/f5a3abbe6e2191a91a8376dd922e4a341f512353))
* Remove high-io Postgres plans (DBTP-2906) ([#1410](https://github.com/uktrade/platform-tools/issues/1410)) ([72e4b95](https://github.com/uktrade/platform-tools/commit/72e4b9587b9d184f3ea40d7844818a77057273f2))


### Bug Fixes

* Add tags to tagless AWS CloudWatch Log Groups (DBTP-2865) ([#1395](https://github.com/uktrade/platform-tools/issues/1395)) ([2ee06f2](https://github.com/uktrade/platform-tools/commit/2ee06f23c29d9c686b2a8b0eb3444efdb4b45627))
* Pass deploy repository through to postgres database copy extension (DBTP-2830) ([#1371](https://github.com/uktrade/platform-tools/issues/1371)) ([a4f4b65](https://github.com/uktrade/platform-tools/commit/a4f4b6573545797f1ee9ac4207fdf40b02fef9a8))


### Dependencies

* Bump click from 8.1.8 to 8.3.2 ([#1413](https://github.com/uktrade/platform-tools/issues/1413)) ([1c6e000](https://github.com/uktrade/platform-tools/commit/1c6e000552c33a5f332f3ac31f28ab23201f06a1))
* Bump datadog/datadog from 4.3.0 to 4.5.0 in /terraform ([#1400](https://github.com/uktrade/platform-tools/issues/1400)) ([91c4ed0](https://github.com/uktrade/platform-tools/commit/91c4ed09324f2b723ad13f4e1afe1bf36036daeb))
* Bump psycopg2-binary from 2.9.11 to 2.9.12 ([#1416](https://github.com/uktrade/platform-tools/issues/1416)) ([3aedec8](https://github.com/uktrade/platform-tools/commit/3aedec8c7436ef177567a24fa856714ca4aa9e11))
* Bump requests from 2.33.0 to 2.33.1 ([#1414](https://github.com/uktrade/platform-tools/issues/1414)) ([c21a3b5](https://github.com/uktrade/platform-tools/commit/c21a3b5433f7fc2e19395c7be547af922f44515c))

## [15.26.0](https://github.com/uktrade/platform-tools/compare/15.25.0...15.26.0) (2026-04-20)


### Features

* Convert scheduled tasks manifests (DBTP-2876) ([#1381](https://github.com/uktrade/platform-tools/issues/1381)) ([a9f30dd](https://github.com/uktrade/platform-tools/commit/a9f30dd8ea0b215aeb76e90b3dd4cb0cb7747301))
* S3 external user access support and encrypt flag (DBTP-2902) ([#1390](https://github.com/uktrade/platform-tools/issues/1390)) ([028521f](https://github.com/uktrade/platform-tools/commit/028521f066290a06cdface942ac6a32dea756850))


### Bug Fixes

* Add check for services directory to config validate command (DBTP-2766) ([#1367](https://github.com/uktrade/platform-tools/issues/1367)) ([aa15c37](https://github.com/uktrade/platform-tools/commit/aa15c37ad44565e737c7459cfbb56959dc285a26))
* Prevent deletion of maintenance page ALB rules during deployments (DBTP-2755) ([#1376](https://github.com/uktrade/platform-tools/issues/1376)) ([67a97d3](https://github.com/uktrade/platform-tools/commit/67a97d32cabaeebc59144ebe5ff935df5555e957))
* Prevent deployment failures when desired count is set to 0 (DBTP-2696) ([#1370](https://github.com/uktrade/platform-tools/issues/1370)) ([acd7f3e](https://github.com/uktrade/platform-tools/commit/acd7f3e7e0ad2f4ad8f72f807f60da69029a8ded))


### Dependencies

* Bump slack-sdk from 3.40.1 to 3.41.0 ([#1366](https://github.com/uktrade/platform-tools/issues/1366)) ([14b927c](https://github.com/uktrade/platform-tools/commit/14b927c5b0164d44edeb72833c2b310594e2488f))

## [15.25.0](https://github.com/uktrade/platform-tools/compare/15.24.1...15.25.0) (2026-03-30)


### Features

* Switch production Postgres to Graviton (DBTP-2742) ([#1350](https://github.com/uktrade/platform-tools/issues/1350)) ([10d6c55](https://github.com/uktrade/platform-tools/commit/10d6c5507667286082a487ed07b28dea4b0aea21))


### Bug Fixes

* Add missing resource to codebase deploy IAM policy (off-ticket) ([#1356](https://github.com/uktrade/platform-tools/issues/1356)) ([f47f0d6](https://github.com/uktrade/platform-tools/commit/f47f0d6b310f6c6e327d5b38258312fdeaf2fdfa))
* Support for new ECS task role naming convention to cross-env S3 policy (DBTP-2766) ([#1358](https://github.com/uktrade/platform-tools/issues/1358)) ([c88a2e3](https://github.com/uktrade/platform-tools/commit/c88a2e374d724201aea3ca26bed2eef2d4bc23d8))


### Dependencies

* Bump requests from 2.32.5 to 2.33.0 ([#1354](https://github.com/uktrade/platform-tools/issues/1354)) ([c6d34ef](https://github.com/uktrade/platform-tools/commit/c6d34ef8045bd9f1a3a0a0ec556c5ec022918986))

## [15.24.1](https://github.com/uktrade/platform-tools/compare/15.24.0...15.24.1) (2026-03-25)


### Bug Fixes

* Propagate version to database copy pipeline (DBTP-2790) ([#1349](https://github.com/uktrade/platform-tools/issues/1349)) ([3c7320e](https://github.com/uktrade/platform-tools/commit/3c7320e1942f15da96878cd51dd22df0b247f1c4))


### Dependencies

* bump DataDog/datadog from 3.84.0 to 4.3.0 in /terraform/extensions ([#1344](https://github.com/uktrade/platform-tools/issues/1344)) ([c4a08b0](https://github.com/uktrade/platform-tools/commit/c4a08b02a91dc25d4ff47f73c85d1c902512ba42))
* bump slack-sdk from 3.40.0 to 3.40.1 ([#1302](https://github.com/uktrade/platform-tools/issues/1302)) ([a4bc8a7](https://github.com/uktrade/platform-tools/commit/a4bc8a779787cdcb144db5b2d3ba4cab9cba791b))

## [15.24.0](https://github.com/uktrade/platform-tools/compare/15.23.0...15.24.0) (2026-03-23)


### Features

* Allow applications to specify specific postgres instance class (off-ticket) ([#1340](https://github.com/uktrade/platform-tools/issues/1340)) ([311df5e](https://github.com/uktrade/platform-tools/commit/311df5e9ece5d6131a6fe335290d94f840e50f91))
* Platform-Helper command to replace copilot svc exec (DBTP-2602) ([#1331](https://github.com/uktrade/platform-tools/issues/1331)) ([76a9435](https://github.com/uktrade/platform-tools/commit/76a9435a6e3c67cc56f45dffa0909176b5d73769))
* Service Autoscaling schedule (DBTP-2709) ([#1287](https://github.com/uktrade/platform-tools/issues/1287)) ([aedf881](https://github.com/uktrade/platform-tools/commit/aedf881f447b3057360321f5dcd201b8290330b1))

## [15.23.0](https://github.com/uktrade/platform-tools/compare/15.22.0...15.23.0) (2026-03-13)


### Features

* Postgres Graviton switchover in non prod (DBTP-2707) ([#1317](https://github.com/uktrade/platform-tools/issues/1317)) ([fdadecc](https://github.com/uktrade/platform-tools/commit/fdadeccc26390a902405c9b67d0d35b3206862c2))


### Bug Fixes

* Permit destroy for aws_acm_certificate_validation (off-ticket) ([#1336](https://github.com/uktrade/platform-tools/issues/1336)) ([84c1504](https://github.com/uktrade/platform-tools/commit/84c1504a42ceacbe21a8dfe7bdea9d370f985994))
* Permit enironment-pipeline to create role:AWSServiceRoleForElasticache (off-ticket) ([#1334](https://github.com/uktrade/platform-tools/issues/1334)) ([e318b12](https://github.com/uktrade/platform-tools/commit/e318b12ca7a4a899e0baa05dcf680ea169cde689))

## [15.22.0](https://github.com/uktrade/platform-tools/compare/15.21.1...15.22.0) (2026-03-09)


### Features

* Move postgres maint window for graviton change (DBTP-2707) ([#1318](https://github.com/uktrade/platform-tools/issues/1318)) ([22e88ff](https://github.com/uktrade/platform-tools/commit/22e88ff0ce1b343ef23e87268148aa0ae8da5611))
* Sort aws config profiles by name (off-ticket) ([#1315](https://github.com/uktrade/platform-tools/issues/1315)) ([151d0e5](https://github.com/uktrade/platform-tools/commit/151d0e5b009daf64a7c7d5194272d71baa3cd51b))


### Bug Fixes

* Scale down services in the correct cluster during DB copy (DBTP-2740) ([#1328](https://github.com/uktrade/platform-tools/issues/1328)) ([632e304](https://github.com/uktrade/platform-tools/commit/632e304a50d9e165b4d55f7d6eac968b6776a928))
* Fix db copy cluster name for decopilotted services (DBTP-2740)(https://github.com/uktrade/platform-tools/pull/1322)([83bc27e](https://github.com/uktrade/platform-tools/commit/83bc27eac9d6f331a1a70dffcc4db23630ed8121)) 



## [15.21.1](https://github.com/uktrade/platform-tools/compare/15.21.0...15.21.1) (2026-03-02)


### Bug Fixes

* Add Docker labels for DataDog metadata (off-ticket) ([#1312](https://github.com/uktrade/platform-tools/issues/1312)) ([09e5562](https://github.com/uktrade/platform-tools/commit/09e5562322982941a1d23e597beba274f6032aee))
* Deploy_repository may be omitted (off-ticket) ([#1313](https://github.com/uktrade/platform-tools/issues/1313)) ([e5e9b62](https://github.com/uktrade/platform-tools/commit/e5e9b62c40992656de82ffabf73199bbe34428f7))

## [15.21.0](https://github.com/uktrade/platform-tools/compare/15.20.1...15.21.0) (2026-02-26)


### Features

* Prevent terraform from destroying CloudFront and domain related resources (DBTP-2665) ([#1257](https://github.com/uktrade/platform-tools/issues/1257)) ([8e3a1b6](https://github.com/uktrade/platform-tools/commit/8e3a1b6b2b7fdb1e1f162711f9c753c0d3809fe8))
* Add deploy repo to Datadog system metadata (off-ticket) ([#1288](https://github.com/uktrade/platform-tools/issues/1288)) ([246d2a4](https://github.com/uktrade/platform-tools/commit/246d2a452233d4c89872b15685ec8884bd6fb003))
* Simplify the system entity in Datadog to group by application rather than service (off-ticket) ([#1283](https://github.com/uktrade/platform-tools/issues/1283)) ([2d94144](https://github.com/uktrade/platform-tools/commit/2d94144a9c5b99757c357f93f2f97a4f865f12cf))
* Support tags for custom image build (off-ticket) ([#1307](https://github.com/uktrade/platform-tools/issues/1307)) ([fb4e436](https://github.com/uktrade/platform-tools/commit/fb4e4360f2049f5edcbaea129f73439f30364308))


### Bug Fixes

* Permission for environment pipeline to create RDS service linked role (off-ticket) ([#1308](https://github.com/uktrade/platform-tools/issues/1308)) ([819b8e1](https://github.com/uktrade/platform-tools/commit/819b8e177ae834218e606dcb19a3b7eb030f9e21))
* Set pid_mode for all task definitions to allow Datadog to collect process metrics (DBTP-2681) ([#1271](https://github.com/uktrade/platform-tools/issues/1271)) ([bff161d](https://github.com/uktrade/platform-tools/commit/bff161dfda22fb6f0b320d10ac1ca12646e8f24f))
* Support for ephemeral ECS task storage overrides (off-ticket) ([#1304](https://github.com/uktrade/platform-tools/issues/1304)) ([578ff81](https://github.com/uktrade/platform-tools/commit/578ff814fdb806257ca39a18d7334c7c234ec9cc))

### Internal

#### Features

* Ability to transfer management of CDN-related resources away from environment terraform (DBTP-2650) ([#1258](https://github.com/uktrade/platform-tools/issues/1258)) ([364b08a](https://github.com/uktrade/platform-tools/commit/364b08a5512a6dac6bede5524396ca6924d52da4))
* Relax CDN access to S3 origins (DBTP-2625) ([#1235](https://github.com/uktrade/platform-tools/issues/1235)) ([f243187](https://github.com/uktrade/platform-tools/commit/f2431871b3bb18d6f784267000553a2f8a852f97))

### Bug Fixes

* S3 bucket policy shouldn't be gated by managed_ingress (DBTP-2625) ([#1303](https://github.com/uktrade/platform-tools/issues/1303)) ([95132a5](https://github.com/uktrade/platform-tools/commit/95132a582d4737c468bcb2c864ca5955575c7bba))

### Dependencies

* bump slack-sdk from 3.39.0 to 3.40.0 ([#1274](https://github.com/uktrade/platform-tools/issues/1274)) ([f794d42](https://github.com/uktrade/platform-tools/commit/f794d42a87ca302b279798cf2686c2c0291f87d7))

## [15.20.1](https://github.com/uktrade/platform-tools/compare/15.20.0...15.20.1) (2026-02-06)


### Bug Fixes

* Pass missing environment variables into custom build projects (DBTP-2659) ([#1260](https://github.com/uktrade/platform-tools/issues/1260)) ([a2331ae](https://github.com/uktrade/platform-tools/commit/a2331aed091c20bbb7952898914fb8c03f6221d9))

## [15.20.0](https://github.com/uktrade/platform-tools/compare/15.19.0...15.20.0) (2026-02-05)


### Features

* Add workspace support and config (DBTP-2578) ([#1204](https://github.com/uktrade/platform-tools/issues/1204)) ([0c8ef0a](https://github.com/uktrade/platform-tools/commit/0c8ef0a0593f8325a3912616e43b7c2a35c63510))
* Ingress security group rules for VPC peering (DBTP-2666) ([#1254](https://github.com/uktrade/platform-tools/issues/1254)) ([1e98525](https://github.com/uktrade/platform-tools/commit/1e985257049378b46719849b235e06fd48d78901))
* Internal - support PSD SCPN custom build steps (DBTP-2659) ([#1251](https://github.com/uktrade/platform-tools/issues/1251)) ([d25865d](https://github.com/uktrade/platform-tools/commit/d25865dedc80cbb018fc2c67dd8655295c41acc8))

## [15.19.0](https://github.com/uktrade/platform-tools/compare/15.18.0...15.19.0) (2026-02-02)


### Features

* Allow multiple hosted zones for VPC peering (DBTP-2660) ([#1246](https://github.com/uktrade/platform-tools/issues/1246)) ([23ef9d4](https://github.com/uktrade/platform-tools/commit/23ef9d4c3d0d1e075aa472a2f153d770691f5856))

## [15.18.0](https://github.com/uktrade/platform-tools/compare/15.17.1...15.18.0) (2026-01-29)


### Features

* Rename codebase pipeline deploy action (off-ticket) ([#1240](https://github.com/uktrade/platform-tools/issues/1240)) ([c98b273](https://github.com/uktrade/platform-tools/commit/c98b273f5eb21972944aacd743709b896f05ac7e))


### Bug Fixes

* Authorise environment pipelines to manipulate egress policy resources (DBTP-2588) ([#1234](https://github.com/uktrade/platform-tools/issues/1234)) ([1eee28d](https://github.com/uktrade/platform-tools/commit/1eee28d80011c0f41ef736f6a3fc5d2769826e0a))
* Enable service connect for non web services (DBTP-2656) ([#1241](https://github.com/uktrade/platform-tools/issues/1241)) ([baf13a6](https://github.com/uktrade/platform-tools/commit/baf13a60ebce8be75210b6d0dd09147e2594a915))

## [15.17.1](https://github.com/uktrade/platform-tools/compare/15.17.0...15.17.1) (2026-01-23)


### Bug Fixes

* Add statements to ECR policy to prevent accidental deletion (DBTP-2622) ([#1215](https://github.com/uktrade/platform-tools/issues/1215)) ([bf7e02e](https://github.com/uktrade/platform-tools/commit/bf7e02ee7596eb27f7eb92269d8105ed7a59f40a))
* Allow Environment Pipelines to create OpenSearch domains ([3fa5e47](https://github.com/uktrade/platform-tools/commit/3fa5e47c4d8030c6f5ca3cd51ccfe48a7aef35a8))


### Dependencies

* bump prettytable from 3.16.0 to 3.17.0 ([#1231](https://github.com/uktrade/platform-tools/issues/1231)) ([6ddd277](https://github.com/uktrade/platform-tools/commit/6ddd277413931f1511538f9372173286922d93eb))
* bump yamllint from 1.37.1 to 1.38.0 ([#1220](https://github.com/uktrade/platform-tools/issues/1220)) ([a9e80e2](https://github.com/uktrade/platform-tools/commit/a9e80e2b799062a8f1c4921750893b2883484518))

## [15.17.0](https://github.com/uktrade/platform-tools/compare/15.16.1...15.17.0) (2026-01-20)


### Features

* Bump minimum Python 3.9 → 3.10 (off-ticket) ([#1062](https://github.com/uktrade/platform-tools/issues/1062)) ([47ceff0](https://github.com/uktrade/platform-tools/commit/47ceff06308a348a6e9683b56c33b20888c2ce92))
* Complete security checklist (SR-4372) ([#1214](https://github.com/uktrade/platform-tools/issues/1214)) ([9150d2a](https://github.com/uktrade/platform-tools/commit/9150d2ad0c623bf10d1bbdb965f1b0f637271638))
* Ensure deployment order of environment-pipeline environments is preserved (DBTP-1854) ([#1192](https://github.com/uktrade/platform-tools/issues/1192)) ([a4900f5](https://github.com/uktrade/platform-tools/commit/a4900f595758386bd8058e6a4a46e063594c7f31))
* Security group egress rules (DBTP-2588) ([#1195](https://github.com/uktrade/platform-tools/issues/1195)) ([1fee673](https://github.com/uktrade/platform-tools/commit/1fee673e0858be0b9f855bffc9392d6c3edfb284))
* Tag pipelines with platform version (DBTP-2494) ([#1210](https://github.com/uktrade/platform-tools/issues/1210)) ([5aba937](https://github.com/uktrade/platform-tools/commit/5aba93720b6ad253e76d62dc8dad4ee277810e57))


### Bug Fixes

* Add permission to replace log subscription filter in codebase pipeline (DBTP-2631) ([#1212](https://github.com/uktrade/platform-tools/issues/1212)) ([0009807](https://github.com/uktrade/platform-tools/commit/00098070aa25069bd1bbb1d5f80f9c0a984be271)) 
* Remove managed upgrades requirement for codebase pipelines (DBTP-2633) ([#1213](https://github.com/uktrade/platform-tools/issues/1213)) ([aaa1cbd](https://github.com/uktrade/platform-tools/commit/aaa1cbdc3f5d09c5a33532bde8e4a85ebe862fa4))
* Service migrate command dropping writable dirs (DBTP-2638) ([#1217](https://github.com/uktrade/platform-tools/issues/1217)) ([013be45](https://github.com/uktrade/platform-tools/commit/013be459afdb895aa061b7b84c7a99b45983748b))
* Service Schema Autoscaling range (off-ticket) ([#1218](https://github.com/uktrade/platform-tools/issues/1218)) ([23dd69a](https://github.com/uktrade/platform-tools/commit/23dd69a6ae54bbe41c0487e46946a75c857f8421))
* Set depends_on values only for new sidecars (DBTP-2632) ([#1216](https://github.com/uktrade/platform-tools/issues/1216)) ([506e80f](https://github.com/uktrade/platform-tools/commit/506e80f0a3167f47e2ed1d3571c67c02b7d572de))

## [15.16.1](https://github.com/uktrade/platform-tools/compare/15.16.0...15.16.1) (2026-01-13)


### Bug Fixes

* Install yq in artifact directory to be used in later stages (off-ticket) ([#1206](https://github.com/uktrade/platform-tools/issues/1206)) ([ae1f363](https://github.com/uktrade/platform-tools/commit/ae1f363bca54f0769f19e61d08c15dc6c351a5d8))


### Dependencies

* Bump schema from 0.7.5 to 0.7.8 ([#1176](https://github.com/uktrade/platform-tools/issues/1176)) ([099f820](https://github.com/uktrade/platform-tools/commit/099f8202d66994dba04a4bdd4eb7658e39c90150))

## [15.16.0](https://github.com/uktrade/platform-tools/compare/15.15.0...15.16.0) (2026-01-09)


### Features

* Move default values into service model (DBTP-2575) ([#1196](https://github.com/uktrade/platform-tools/issues/1196)) ([da4eac9](https://github.com/uktrade/platform-tools/commit/da4eac9d01c3d184c6529b6eb29f5e777cc10676))
* Prevent environment resources being deleted by env pipeline (DBTP-2430) ([#1189](https://github.com/uktrade/platform-tools/issues/1189)) ([532be9c](https://github.com/uktrade/platform-tools/commit/532be9cc4d4666a72a7a6eb018938af1dc224a04))
* Versioning checks for auto (DBTP-2568) ([#1167](https://github.com/uktrade/platform-tools/issues/1167)) ([fd7b5ab](https://github.com/uktrade/platform-tools/commit/fd7b5ab83078c532ff9506aa77e88be19ccce0b3))


### Bug Fixes

* Accept deploy remote URL without .git suffix (off-ticket) ([#1197](https://github.com/uktrade/platform-tools/issues/1197)) ([59c5b02](https://github.com/uktrade/platform-tools/commit/59c5b027bf266651c63aefd3b8df7b916375e83f))
* Diff exit code causes copilot deploy to fail (DBTP-2603) ([#1194](https://github.com/uktrade/platform-tools/issues/1194)) ([fefbb6f](https://github.com/uktrade/platform-tools/commit/fefbb6fa50ee603183dea13cdc0f9a24f3c42fe1))
* Error when creating listener rules for an environment if not all services are deployed (off-ticket) ([#1190](https://github.com/uktrade/platform-tools/issues/1190)) ([8713626](https://github.com/uktrade/platform-tools/commit/8713626bf62cd113d40edd7b25ab299ef3d12399))
* Update CodeBuild to only use Python-based yq (DBTP-2574) ([#1187](https://github.com/uktrade/platform-tools/issues/1187)) ([991e8c8](https://github.com/uktrade/platform-tools/commit/991e8c81ce786c6c707b8e1a1ceb00ec1fa7de15))
* Update references to latest lambda layer version (DBTP-2500) ([#1200](https://github.com/uktrade/platform-tools/issues/1200)) ([8df3f74](https://github.com/uktrade/platform-tools/commit/8df3f748f50eb97e03e94f648be58b72e07569e5))
* We need to check types before trying to process the data (off-ticket) ([#1199](https://github.com/uktrade/platform-tools/issues/1199)) ([19831f6](https://github.com/uktrade/platform-tools/commit/19831f67070b244bd3e26f7104cb4b751591c2de))


### Dependencies

* Bump DataDog/datadog from 3.57.0 to 3.84.0 in /terraform/datadog ([#1152](https://github.com/uktrade/platform-tools/issues/1152)) ([e378c95](https://github.com/uktrade/platform-tools/commit/e378c953ca914e7afd7399249513dce26cb872ff))
* Bump slack-sdk from 3.34.0 to 3.39.0 ([#1177](https://github.com/uktrade/platform-tools/issues/1177)) ([f4105d8](https://github.com/uktrade/platform-tools/commit/f4105d842e5576f1f3f27cc337cd649c38a46d4d))

## [15.15.0](https://github.com/uktrade/platform-tools/compare/15.14.1...15.15.0) (2025-12-17)


### Features

* **Centralised services only** - Remove platform-helper version parameter from environment pipeline(s).
  Once a service has been centralised their environment pipelines are pinned to the latest version and cannot be overriden (off-ticket) 
  ([#1184](https://github.com/uktrade/platform-tools/issues/1184)) ([8771971](https://github.com/uktrade/platform-tools/commit/877197184036734db88b22f0398551af909c029a))

* **Decopiloted services only** - Added missing properties to service model and changed some datatypes. (DBTP-2507) ([#1178](https://github.com/uktrade/platform-tools/issues/1178)) ([b4fb99a](https://github.com/uktrade/platform-tools/commit/b4fb99a9cf14c758c681ef12a06fb679823bf810))


### Bug Fixes

* **Decopiloted services only** - Ensure Codebase pipeline fails when ALB rule update fails (DBTP-2583) ([#1181](https://github.com/uktrade/platform-tools/issues/1181)) ([8bec744](https://github.com/uktrade/platform-tools/commit/8bec744300d36c4580836ce69d6fb557ce79e230))
* Increase Codebase pipeline artefact bucket lifecycle from 10 to 60 days (DBTP-2556) ([#1188](https://github.com/uktrade/platform-tools/issues/1188)) ([48fa726](https://github.com/uktrade/platform-tools/commit/48fa72682f82639649cb8755d0ba22895e6dacd4))
* Resolve git command error in Codebase pipeline (off-ticket) ([#1185](https://github.com/uktrade/platform-tools/issues/1185)) ([d4b57db](https://github.com/uktrade/platform-tools/commit/d4b57db00307217809af627b815d12596b5f3b45))

## [15.14.1](https://github.com/uktrade/platform-tools/compare/15.14.0...15.14.1) (2025-12-10)


### Bug Fixes

* Do not deploy update-alb-rules for copilot mode (off-ticket) ([#1179](https://github.com/uktrade/platform-tools/issues/1179)) ([741ec5a](https://github.com/uktrade/platform-tools/commit/741ec5a6524ae20c146e8b0d2d5809533fdf0bb8))

## [15.14.0](https://github.com/uktrade/platform-tools/compare/15.13.1...15.14.0) (2025-12-10)


### Features

* Add back update ALB rules to pipeline (DBTP-2535) ([#1165](https://github.com/uktrade/platform-tools/issues/1165)) ([fd66281](https://github.com/uktrade/platform-tools/commit/fd66281b4263f9b5cee9673bbe92b75bfdf81165))
* Create new platform ALB rules (DBTP-2402) ([#1142](https://github.com/uktrade/platform-tools/issues/1142)) ([4e3104f](https://github.com/uktrade/platform-tools/commit/4e3104f4ec452092457dc4d3219a553cdd7e71a1))
* Pin modules and helper version for auto (DBTP-2493) ([#1162](https://github.com/uktrade/platform-tools/issues/1162)) ([af94f48](https://github.com/uktrade/platform-tools/commit/af94f48a195601cb729f082796984ad01e913c2a))
* Post-nopilot load balancer rules (DBTP-2402) ([#1136](https://github.com/uktrade/platform-tools/issues/1136)) ([989d28b](https://github.com/uktrade/platform-tools/commit/989d28b5c80e7236504cc151aa11a41c78bfd008))
* Validations for `auto` platform-helper default-version (DBTP-2493) ([#1164](https://github.com/uktrade/platform-tools/issues/1164)) ([03a1826](https://github.com/uktrade/platform-tools/commit/03a18269c9678a58320145a87c46b748eecdf222))


### Bug Fixes

* Add missing pipeline input artifact (off-ticket) ([#1160](https://github.com/uktrade/platform-tools/issues/1160)) ([94f8674](https://github.com/uktrade/platform-tools/commit/94f8674652a949342b4de8436e38577c94d50162))
* Allows manual approvals in codebase pipelines with auto (DBTP-2498) ([#1169](https://github.com/uktrade/platform-tools/issues/1169)) ([63ebcda](https://github.com/uktrade/platform-tools/commit/63ebcdadaa8fba603b09ed56bbf693858b451157))
* Pipeline domain tests do not need to validate config test data (off-ticket) ([#1168](https://github.com/uktrade/platform-tools/issues/1168)) ([cb70a2e](https://github.com/uktrade/platform-tools/commit/cb70a2e2105f90421fddab772217381b393dccf2))
* Remove failing codestar connection validation (DBTP-2550) ([#1163](https://github.com/uktrade/platform-tools/issues/1163)) ([7f88e7d](https://github.com/uktrade/platform-tools/commit/7f88e7d07bf5a3024ddacee1f0ee4d23e4acebb4))
* Send deployment failure notifications to Slack channel (DBTP-2512) ([#1159](https://github.com/uktrade/platform-tools/issues/1159)) ([30a829e](https://github.com/uktrade/platform-tools/commit/30a829e1c963487cd14a2889bd761323d9f620e3))


### Dependencies

* Bump boto3 from 1.35.49 to 1.35.99 ([#1063](https://github.com/uktrade/platform-tools/issues/1063)) ([857450c](https://github.com/uktrade/platform-tools/commit/857450c62945f42e689636e5068cbc163ac70753))
* Bump psycopg2-binary from 2.9.10 to 2.9.11 ([#1093](https://github.com/uktrade/platform-tools/issues/1093)) ([4958c9c](https://github.com/uktrade/platform-tools/commit/4958c9c37122e54a123f402c687c3646b74f1419))

## [15.13.1](https://github.com/uktrade/platform-tools/compare/15.13.0...15.13.1) (2025-11-26)


### Bug Fixes

* Changed http alias type to support multiple domain aliases in service config (off-ticket) ([#1157](https://github.com/uktrade/platform-tools/issues/1157)) ([45c63ee](https://github.com/uktrade/platform-tools/commit/45c63ee7928cb656bdb7b4dbe59a9058c3977916))

## [15.13.0](https://github.com/uktrade/platform-tools/compare/15.12.1...15.13.0) (2025-11-25)


### Features

* Codebase pipeline stage to install shared build tools (DBTP-2484) ([#1129](https://github.com/uktrade/platform-tools/issues/1129)) ([1ff56c5](https://github.com/uktrade/platform-tools/commit/1ff56c52a1ea64a013a20c9af0675f70efa6ffb5))
* Conduit retrieves VPC name from a single location (off-ticket) ([#1146](https://github.com/uktrade/platform-tools/issues/1146)) ([eb451f4](https://github.com/uktrade/platform-tools/commit/eb451f40518d547138a032984aac6b3dd817405f))
* Create platform secrets (DBTP-2499) ([#1130](https://github.com/uktrade/platform-tools/issues/1130)) ([2639763](https://github.com/uktrade/platform-tools/commit/26397638ed2e260e00a8df3da003539e74ad6a19))
* Enable additional CloudFront metrics to enhance Datadog reporting (DBTP-2218) ([#1122](https://github.com/uktrade/platform-tools/issues/1122)) ([f020465](https://github.com/uktrade/platform-tools/commit/f020465663e82266e063d43ee67b784216df9283))
* Refactor secrets copy command (DBTP-2506) ([#1143](https://github.com/uktrade/platform-tools/issues/1143)) ([54ef5a3](https://github.com/uktrade/platform-tools/commit/54ef5a35ee328a29cbb042189895b27aa8db605a))
* Remove secrets list command (DBTP-2505) ([#1140](https://github.com/uktrade/platform-tools/issues/1140)) ([972c90c](https://github.com/uktrade/platform-tools/commit/972c90cb72dada0ec1e120a3a4911d4d1e8052f6))
* Validation for service model fields (off-ticket) ([#1151](https://github.com/uktrade/platform-tools/issues/1151)) ([017aab3](https://github.com/uktrade/platform-tools/commit/017aab36d0dbe548d72a912eb5877b83c1518d31))


### Bug Fixes

* Add support for sticky sessions (off-ticket) ([#1156](https://github.com/uktrade/platform-tools/issues/1156)) ([ad2ae01](https://github.com/uktrade/platform-tools/commit/ad2ae01858d7cfbad3952dc3288e748c2be377c3))
* Allow ecs cluster without an alb extension (off-ticket) ([#1155](https://github.com/uktrade/platform-tools/issues/1155)) ([77c6fe3](https://github.com/uktrade/platform-tools/commit/77c6fe39c29bdb89e54430b06f6ae7377f4cee84))
* ECS cluster depends on ALB creation (off-ticket) ([#1131](https://github.com/uktrade/platform-tools/issues/1131)) ([bc8d8f3](https://github.com/uktrade/platform-tools/commit/bc8d8f3dbd7fb12319fc96995a3bbe84f0b5a058))
* Ensure minimum capacity on deployment (DBTP-2510) ([#1138](https://github.com/uktrade/platform-tools/issues/1138)) ([c1a0cb1](https://github.com/uktrade/platform-tools/commit/c1a0cb1127aeca74c18600f1a835ec7f4433fadc))
* Give OpenSearch upgrade permission to env pipelines (off-ticket) ([#1141](https://github.com/uktrade/platform-tools/issues/1141)) ([0c8fb99](https://github.com/uktrade/platform-tools/commit/0c8fb995b3c53090bcfda56350abd2ca2399d6b7))
* Improve deployment logs (DBTP-2485) ([#1134](https://github.com/uktrade/platform-tools/issues/1134)) ([59053d6](https://github.com/uktrade/platform-tools/commit/59053d6671efe0ad0645007b67c77d9aaed0ee4d))
* Migrate service manifests removes config (DBTP-2476) ([#1120](https://github.com/uktrade/platform-tools/issues/1120)) ([f89c1ca](https://github.com/uktrade/platform-tools/commit/f89c1cac63a6531a2eb72cd833528c8155652f92))
* Missing permission for codebase pipelines (off-ticket) ([#1150](https://github.com/uktrade/platform-tools/issues/1150)) ([cf229f2](https://github.com/uktrade/platform-tools/commit/cf229f2cb6bfb95d794be8bc5663931f1eac7e2a))
* No data_migration for static S3 buckets (DBTP-2533) ([#1154](https://github.com/uktrade/platform-tools/issues/1154)) ([b81b43f](https://github.com/uktrade/platform-tools/commit/b81b43f7e353f02e9354b4617ca1fdea949de8af))
* Service type enum serialisation error (Off-ticket) ([#1147](https://github.com/uktrade/platform-tools/issues/1147)) ([84416bf](https://github.com/uktrade/platform-tools/commit/84416bf28208d9269df954dd311427b0265e78e0))
* Show cloudwatch log URL for failing container (off-ticket) ([#1139](https://github.com/uktrade/platform-tools/issues/1139)) ([f288881](https://github.com/uktrade/platform-tools/commit/f288881aa96e29cd940a24636919f0d90af1f40a))
* Various bug fixes around removing Copilot (DBTP-2469) ([#1114](https://github.com/uktrade/platform-tools/issues/1114)) ([d2bd641](https://github.com/uktrade/platform-tools/commit/d2bd6411d4c9e23376ce92c90286b8ecdd1efb70))

## [15.12.1](https://github.com/uktrade/platform-tools/compare/15.12.0...15.12.1) (2025-10-28)


### Bug Fixes

* Revert back to the Python based yq variant (DBTP-2475) ([#1116](https://github.com/uktrade/platform-tools/issues/1116)) ([bf5bef6](https://github.com/uktrade/platform-tools/commit/bf5bef6853850cd67b6b1246d7704affefea18c6))

## [15.12.0](https://github.com/uktrade/platform-tools/compare/15.11.0...15.12.0) (2025-10-27)


### Features

* New SSM parameter for each service (DBTP-2452) ([#1103](https://github.com/uktrade/platform-tools/issues/1103)) ([76247e1](https://github.com/uktrade/platform-tools/commit/76247e19b45076388579d55017e5b8d51f7aa5e4))


### Bug Fixes

* Cannot find platform target group by tags (DBTP-2454) ([#1106](https://github.com/uktrade/platform-tools/issues/1106)) ([169e36b](https://github.com/uktrade/platform-tools/commit/169e36b1711ca6cfa0d285bd6e5c0b2990363721))
* Cluster arn variable not handling exception (Off-Ticket) ([#1111](https://github.com/uktrade/platform-tools/issues/1111)) ([0254dcb](https://github.com/uktrade/platform-tools/commit/0254dcbde28ee7c0ed03f9f6ffebefd0fd74b602))
* Increase pipeline artefact bucket lifecycle policy (DBTP-2465) ([#1112](https://github.com/uktrade/platform-tools/issues/1112)) ([29b996d](https://github.com/uktrade/platform-tools/commit/29b996d267bb2047985a2e9abb985f735df16917))
* Remove duplicate load_application (off-ticket) ([#1110](https://github.com/uktrade/platform-tools/issues/1110)) ([7b0d0f1](https://github.com/uktrade/platform-tools/commit/7b0d0f1a0462587fcd2f4d58d8b66acb3ef0a790))
* Update terraform ecs cluster name in conduit (DBTP-2453) ([#1101](https://github.com/uktrade/platform-tools/issues/1101)) ([92c3b7e](https://github.com/uktrade/platform-tools/commit/92c3b7e1fad5dcf3eaf5e59dd666470a82560f3a))
* When deployment mode is 'platform' do not deploy copilot env (DBTP-2451) ([#1098](https://github.com/uktrade/platform-tools/issues/1098)) ([d855a9f](https://github.com/uktrade/platform-tools/commit/d855a9f387d6405d92e25c77413a3630ef808c0d))

## [15.11.0](https://github.com/uktrade/platform-tools/compare/15.10.0...15.11.0) (2025-10-23)


### Features

* Add deploy command to codebase pipelines (DBTP-2162) ([#1055](https://github.com/uktrade/platform-tools/issues/1055)) ([08e53ff](https://github.com/uktrade/platform-tools/commit/08e53ff79b9623705ae47a4e31309407ce4a6ea2))
* Add service deploy command (DBTP-2250) ([#1030](https://github.com/uktrade/platform-tools/issues/1030)) ([afc15cf](https://github.com/uktrade/platform-tools/commit/afc15cf8c1837b9e7ccba9ddc6c4065aaaa45c98))
* Control temporary file systems (DBTP-2284) ([#1048](https://github.com/uktrade/platform-tools/issues/1048)) ([e59e01a](https://github.com/uktrade/platform-tools/commit/e59e01a712d91a105040d5be7d32dfec00c60d1e))
* Dynamically determine which iam role to use when generating aws config profiles (off-ticket) ([#1057](https://github.com/uktrade/platform-tools/issues/1057)) ([70f5303](https://github.com/uktrade/platform-tools/commit/70f530382604d8403132e7227775b456807a710d))
* ECS service autoscaling (DBTP-2373) ([#1068](https://github.com/uktrade/platform-tools/issues/1068)) ([fe10cdc](https://github.com/uktrade/platform-tools/commit/fe10cdc98db96d6134a09fdbf83a78c738f4567f))
* Internal alb rule (DBTP-2163) ([#1037](https://github.com/uktrade/platform-tools/issues/1037)) ([8bf48de](https://github.com/uktrade/platform-tools/commit/8bf48de1a05e049a9f1b876ded70dcff8bb1f15d))
* Move service terraform and deploy stages into a single stage (DBTP-2406) ([#1073](https://github.com/uktrade/platform-tools/issues/1073)) ([84b3834](https://github.com/uktrade/platform-tools/commit/84b3834fe9674dc9a287d38cce4f14ed8196e4b1))
* Pipeline update ALB rules (DBTP-2164) ([#1085](https://github.com/uktrade/platform-tools/issues/1085)) ([2214e82](https://github.com/uktrade/platform-tools/commit/2214e827417c1f2b9272086bc6a114e4c783d278))
* Standardise backup retention periods for PostgreSQL databases (DBTP-2372) ([#1082](https://github.com/uktrade/platform-tools/issues/1082)) ([f1e2369](https://github.com/uktrade/platform-tools/commit/f1e2369515172e36bd15f661d013925bbb363fc5))


### Bug Fixes

* Add move blocks for copilot deploy codebuild (DBTP-2406) ([#1083](https://github.com/uktrade/platform-tools/issues/1083)) ([d0d63a8](https://github.com/uktrade/platform-tools/commit/d0d63a88b9572fb21c922000a8e10bd403d992cb))
* Add pidmode task (DBTP-2456) ([#1102](https://github.com/uktrade/platform-tools/issues/1102)) ([3bfe0ef](https://github.com/uktrade/platform-tools/commit/3bfe0ef5abbc687f35da39420659f4b6f7ef7ba2))
* Ensure deterministic ordering of pipeline actions (DBTP-2406) ([#1095](https://github.com/uktrade/platform-tools/issues/1095)) ([8c79d4a](https://github.com/uktrade/platform-tools/commit/8c79d4a27497233aba187182b0ee65fe5959c4d0))
* Ensure terraformed ALB is retrieved (off-ticket) ([#1072](https://github.com/uktrade/platform-tools/issues/1072)) ([f171b34](https://github.com/uktrade/platform-tools/commit/f171b34cbcc9a2c7be50032597757f83ca7e17ca))
* Get deployment status faster (off-ticket) ([#1090](https://github.com/uktrade/platform-tools/issues/1090)) ([0fceb6f](https://github.com/uktrade/platform-tools/commit/0fceb6fbab352de72622489a202c266cdae294f8))
* Group dummy rules (off-ticket) ([#1069](https://github.com/uktrade/platform-tools/issues/1069)) ([1d9a048](https://github.com/uktrade/platform-tools/commit/1d9a048c731020580f1ad690b57f1c60ec7ea593))
* Make data copy select the correct client version (off-ticket) ([#1107](https://github.com/uktrade/platform-tools/issues/1107)) ([8813c61](https://github.com/uktrade/platform-tools/commit/8813c6186e2c6955629ebeec7081789015db0ada))
* Only add traffic switch action in dual deployment modules (DBTP-2450) ([#1097](https://github.com/uktrade/platform-tools/issues/1097)) ([467bf3a](https://github.com/uktrade/platform-tools/commit/467bf3adacaa06235ef5eaf96b4963e8e27a901e))
* Reduce IAM policy size to within limit on CodeBuild role (DBTP-2121) ([#1091](https://github.com/uktrade/platform-tools/issues/1091)) ([d3872d3](https://github.com/uktrade/platform-tools/commit/d3872d330fb232777198f24d401ad2c3abc510f3))


### Dependencies

* Bump prettytable from 3.12.0 to 3.16.0 ([#1021](https://github.com/uktrade/platform-tools/issues/1021)) ([8168b08](https://github.com/uktrade/platform-tools/commit/8168b083f0bf117f0fd18981c988b7f06de6648d))
* Bump requests from 2.32.4 to 2.32.5 ([#1059](https://github.com/uktrade/platform-tools/issues/1059)) ([002f7de](https://github.com/uktrade/platform-tools/commit/002f7def882b3ab51a38176ebda98f9052ff546a))


### Documentation

* Do not include internal commands in exported docs (DBTP-2389) ([#1061](https://github.com/uktrade/platform-tools/issues/1061)) ([c1d89f3](https://github.com/uktrade/platform-tools/commit/c1d89f30e8b52cd928ba7d25e3ccc19af5cfe4bf))

## [15.10.0](https://github.com/uktrade/platform-tools/compare/15.9.0...15.10.0) (2025-09-29)


### Features

* Add `apply_immediately` PostgreSQL configuration (DBTP-2351) ([#1047](https://github.com/uktrade/platform-tools/issues/1047)) ([ffcc093](https://github.com/uktrade/platform-tools/commit/ffcc093d183df0cd77c3c1dc5ca2d29606f4b913))
* Migrate copilot manifests (DBTP-2300) ([#1038](https://github.com/uktrade/platform-tools/issues/1038)) ([77105ce](https://github.com/uktrade/platform-tools/commit/77105cea504d0fcd07dabf13ab0c75a1f380605c))
* Remove unused env_root property (DBTP-2302) ([#1040](https://github.com/uktrade/platform-tools/issues/1040)) ([7b2f1ed](https://github.com/uktrade/platform-tools/commit/7b2f1ed749b79614ed86ab81d5447a20723f7ac8))
* Specify environment specific PostgreSQL versions (DBTP-2351) ([#1046](https://github.com/uktrade/platform-tools/issues/1046)) ([fd49007](https://github.com/uktrade/platform-tools/commit/fd490079064f90a05c39aaa55ececa969132907e))


### Dependencies

* Bump jinja2-simple-tags from 0.5.0 to 0.6.1 ([#1031](https://github.com/uktrade/platform-tools/issues/1031)) ([ae588f6](https://github.com/uktrade/platform-tools/commit/ae588f656f2a0af002b359da47f52fb25b1cb884))

## [15.9.0](https://github.com/uktrade/platform-tools/compare/15.8.0...15.9.0) (2025-09-09)


### Features

* Apply ecs-service terraform in codebase pipelines (DBTP-2160) ([#970](https://github.com/uktrade/platform-tools/issues/970)) ([175c899](https://github.com/uktrade/platform-tools/commit/175c899044e5dbecbe3365d5516085c16298d676))
* Configure default providers for pipeline terraform to allow apply only with relevant profile and account_ids (DBPT-2031) ([#982](https://github.com/uktrade/platform-tools/issues/982)) ([bbc7f58](https://github.com/uktrade/platform-tools/commit/bbc7f58f3f97ec426e889f1976a584f0251b3945))
* Convert copilot overrides (DBTP-2231) ([#993](https://github.com/uktrade/platform-tools/issues/993)) ([a53ba2f](https://github.com/uktrade/platform-tools/commit/a53ba2f327259e7f7f0bf6293288b37de3abfb3f))
* Replace copilot service addons (DBTP-2230) ([#994](https://github.com/uktrade/platform-tools/issues/994)) ([f695c26](https://github.com/uktrade/platform-tools/commit/f695c26641dd80fefdb4275dde0d3868dc26e509))
* Service config migration (DBTP-2195) ([#916](https://github.com/uktrade/platform-tools/issues/916)) ([a9fdacb](https://github.com/uktrade/platform-tools/commit/a9fdacb5ddb7b95aa788ea82790fe4886bf7d1d0))


### Bug Fixes

* Add additional tags to maintenance page rules (DBTP-2281) ([#1034](https://github.com/uktrade/platform-tools/issues/1034)) ([90b177d](https://github.com/uktrade/platform-tools/commit/90b177d921880005b32b018325c1c361227cf78b))
* False success from pipeline after failed deployment (DBTP-2311) ([#1033](https://github.com/uktrade/platform-tools/issues/1033)) ([2f1ba5e](https://github.com/uktrade/platform-tools/commit/2f1ba5e2b3372a423bc1fd66154480e5209f56d8))
* Make service terraform pipeline stage conditional (off-ticket) ([#1020](https://github.com/uktrade/platform-tools/issues/1020)) ([c3c8c17](https://github.com/uktrade/platform-tools/commit/c3c8c17810436a3eb67143281980e5c8b3d4aa9f))
* Update Terraform AWS provider version (DBTP-2263) ([#1015](https://github.com/uktrade/platform-tools/issues/1015)) ([9f72fcc](https://github.com/uktrade/platform-tools/commit/9f72fcce2cb70eefa0224ece5840d9bc2e221585))
* Update terraform versions (DBTP-1704) ([#991](https://github.com/uktrade/platform-tools/issues/991)) ([b7f52da](https://github.com/uktrade/platform-tools/commit/b7f52daf06138fd88161adfd86ce9def0c88e3ea))


### Dependencies

* Bump checkov from 3.2.458 to 3.2.461 ([#988](https://github.com/uktrade/platform-tools/issues/988)) ([7a978ea](https://github.com/uktrade/platform-tools/commit/7a978ea041d9a2aeed5601e16c4eaf63538ecd6b))
* Bump jsonschema from 4.17.3 to 4.25.1 ([#995](https://github.com/uktrade/platform-tools/issues/995)) ([a1c9d34](https://github.com/uktrade/platform-tools/commit/a1c9d34f87cd41a9e83f48f25ee2f076e3ff7e86))
* Bump yamllint from 1.35.1 to 1.37.1 ([#1016](https://github.com/uktrade/platform-tools/issues/1016)) ([52e2626](https://github.com/uktrade/platform-tools/commit/52e2626cba11199f1dc52ce3c3458228c62b7f40))

## [15.8.0](https://github.com/uktrade/platform-tools/compare/15.7.0...15.8.0) (2025-08-13)


### Features

* Constrain environment terraform to only apply in the relevant aws account ID (DBTP-2031) ([#977](https://github.com/uktrade/platform-tools/issues/977)) ([f29e37e](https://github.com/uktrade/platform-tools/commit/f29e37e04f695f18b5f59cc7aaf225962506ef56))
* Various updates and enhancements to Datadog service metadata (DBTP-2244) ([#969](https://github.com/uktrade/platform-tools/issues/969)) ([2e45b38](https://github.com/uktrade/platform-tools/commit/2e45b38e7359f0f0667ee7f3d97b9f2b230c470d))


### Bug Fixes

* Allow multiple destination environments for a database copy pipeline (off-ticket) ([#971](https://github.com/uktrade/platform-tools/issues/971)) ([0ae916f](https://github.com/uktrade/platform-tools/commit/0ae916fa5a76b6154abb6978e80d721dd75fd3c3))
* Reduce addons parameter size (DBTP-2272) ([#987](https://github.com/uktrade/platform-tools/issues/987)) ([f60d949](https://github.com/uktrade/platform-tools/commit/f60d949a03a3de1e92e046a39990e14b0a9532a7))
* Remove obsolete SSM param (DBTP-2264) ([#986](https://github.com/uktrade/platform-tools/issues/986)) ([e026763](https://github.com/uktrade/platform-tools/commit/e02676377b5972f0f12827ba4964c1411f323d87))


### Dependencies

* Bump checkov from 3.2.453 to 3.2.457 ([#964](https://github.com/uktrade/platform-tools/issues/964)) ([c5881d8](https://github.com/uktrade/platform-tools/commit/c5881d8b86144469b7ef025fdf296eefc9416e18))
* Bump checkov from 3.2.457 to 3.2.458 ([#975](https://github.com/uktrade/platform-tools/issues/975)) ([0b64188](https://github.com/uktrade/platform-tools/commit/0b641886ad4babb163f71ee25c103ab301dfd427))
* Bump mypy-boto3-codebuild from 1.37.29 to 1.40.0 ([#968](https://github.com/uktrade/platform-tools/issues/968)) ([8e7b2ad](https://github.com/uktrade/platform-tools/commit/8e7b2ada2e8bbb12d3bed8a9c24d8b954bdb4017))

## [15.7.0](https://github.com/uktrade/platform-tools/compare/15.6.0...15.7.0) (2025-08-04)


### Features

* Cache invalidations in the codebase pipelines (DBTP-2105) ([#891](https://github.com/uktrade/platform-tools/issues/891)) ([12be322](https://github.com/uktrade/platform-tools/commit/12be322a3b8b77a68edcfb9c150293cd1ec09c19))
* Service generate command (DBTP-2155) ([#915](https://github.com/uktrade/platform-tools/issues/915)) ([ecf20d5](https://github.com/uktrade/platform-tools/commit/ecf20d57e3cd495290e5c8c348bbd095af43fe81))
* Terraform resources for ECS service (DBTP-2154) ([#909](https://github.com/uktrade/platform-tools/issues/909)) ([e47fbdf](https://github.com/uktrade/platform-tools/commit/e47fbdfc44844aa7984bff8fc1445a602375efd9))


### Bug Fixes

* Give permission for DataDog process level resource monitoring (DBTP-2238) ([#918](https://github.com/uktrade/platform-tools/issues/918)) ([23b750a](https://github.com/uktrade/platform-tools/commit/23b750ab2d61b416726a9b9e10918982a3c1a437))


### Dependencies

* Bump aiohttp from 3.11.16 to 3.12.14 ([#923](https://github.com/uktrade/platform-tools/issues/923)) ([0e6717a](https://github.com/uktrade/platform-tools/commit/0e6717a9cdbde09f5fb81a64f15c7f19f1a870fc))
* Bump cfn-lint from 1.33.2 to 1.38.0 ([#927](https://github.com/uktrade/platform-tools/issues/927)) ([c9e6b91](https://github.com/uktrade/platform-tools/commit/c9e6b919e8624b0b5f6a5e5ca347dc56bd5a4f34))
* Bump checkov from 3.2.405 to 3.2.453 ([#926](https://github.com/uktrade/platform-tools/issues/926)) ([1c6b220](https://github.com/uktrade/platform-tools/commit/1c6b2206d5a636cccd433bc5f3b8532ceb86226b))
* Bump protobuf from 4.25.5 to 4.25.8 ([#935](https://github.com/uktrade/platform-tools/issues/935)) ([4d985d3](https://github.com/uktrade/platform-tools/commit/4d985d37c54da5d79d7c952010625173f2fd1a6c))
* Bump pycares from 4.6.0 to 4.9.0 ([#922](https://github.com/uktrade/platform-tools/issues/922)) ([cd38f84](https://github.com/uktrade/platform-tools/commit/cd38f846a0aa618eabf589c4c189682f81b84a0e))
* Bump pyyaml from 6.0.1 to 6.0.2 ([#932](https://github.com/uktrade/platform-tools/issues/932)) ([bb285e1](https://github.com/uktrade/platform-tools/commit/bb285e18fbddb8516984152ea3cc70c9e7627860))
* Bump requests from 2.32.3 to 2.32.4 ([#924](https://github.com/uktrade/platform-tools/issues/924)) ([2e3cafb](https://github.com/uktrade/platform-tools/commit/2e3cafbb8918820604e1be4c7becbd8566b6f935))
* Bump semver from 3.0.2 to 3.0.4 ([#965](https://github.com/uktrade/platform-tools/issues/965)) ([de9c169](https://github.com/uktrade/platform-tools/commit/de9c169541a021f439fd48e0657f1ed23d578a61))
* Bump tomlkit from 0.12.5 to 0.13.3 ([#928](https://github.com/uktrade/platform-tools/issues/928)) ([7326bbc](https://github.com/uktrade/platform-tools/commit/7326bbcbaef83c7ca0db71110b19097324cb3391))

## [15.6.0](https://github.com/uktrade/platform-tools/compare/15.5.0...15.6.0) (2025-07-15)


### Features

* Add link to standard dashboard to each service (DBTP-2193) ([#912](https://github.com/uktrade/platform-tools/issues/912)) ([9215103](https://github.com/uktrade/platform-tools/commit/921510328b6cd4b4087e5a7feb395dac5fac47fa))
* Conduit and data copy new sg (DBPT-2074) ([#908](https://github.com/uktrade/platform-tools/issues/908)) ([d9234ae](https://github.com/uktrade/platform-tools/commit/d9234ae6472314009981a97f1c252338321f1d0f))


### Bug Fixes

* Add CreateCluster permission (off-ticket) ([#913](https://github.com/uktrade/platform-tools/issues/913)) ([52c705d](https://github.com/uktrade/platform-tools/commit/52c705d6137e270342fa381b4a1bccd7e80addc8))
* Handle missing ssm permission when getting environment details (off-ticket) ([#914](https://github.com/uktrade/platform-tools/issues/914)) ([c503c7d](https://github.com/uktrade/platform-tools/commit/c503c7d58cda0c1e5ed2fa50c85861afba2f1325))
* Update db clear script (off-ticket) ([#910](https://github.com/uktrade/platform-tools/issues/910)) ([9d66a44](https://github.com/uktrade/platform-tools/commit/9d66a44023d2cbe3621f5023fee76529d2886e23))

## [15.5.0](https://github.com/uktrade/platform-tools/compare/15.4.2...15.5.0) (2025-07-08)


### Features

* Create Terraform ECS cluster (DBTP-2153) ([#905](https://github.com/uktrade/platform-tools/issues/905)) ([4e29864](https://github.com/uktrade/platform-tools/commit/4e298642628d6f92f84a1e59d60f62903649dbc7))
* Update platform schema to include service deployment mode (DBTP-2152) ([#906](https://github.com/uktrade/platform-tools/issues/906)) ([c7b3cf9](https://github.com/uktrade/platform-tools/commit/c7b3cf9436e8b5edadbdaf59e064ae79b5e57242))


### Bug Fixes

* Add default value for service-deployment-mode (DBTP-2153) ([#907](https://github.com/uktrade/platform-tools/issues/907)) ([8f8a360](https://github.com/uktrade/platform-tools/commit/8f8a360baea0805f2a582b247c586d9143590fb3))
* Conduit missing SSM parameters bug (DBTP-2112) ([#902](https://github.com/uktrade/platform-tools/issues/902)) ([74bb3d1](https://github.com/uktrade/platform-tools/commit/74bb3d12426b6c0860f152b609fdf78d5da01e32))
* Update data copy clear script to remove functions, view and sequences (DBTP-2150) ([#903](https://github.com/uktrade/platform-tools/issues/903)) ([578ef39](https://github.com/uktrade/platform-tools/commit/578ef39233dfeea4b14ac990611f8c30e520001e))

## [15.4.2](https://github.com/uktrade/platform-tools/compare/15.4.1...15.4.2) (2025-06-26)


### Bug Fixes

* Fix codestar in database copy (off-ticket) ([#900](https://github.com/uktrade/platform-tools/issues/900)) ([eb4655d](https://github.com/uktrade/platform-tools/commit/eb4655dd7a46b439c74a5a7935a3d6c0831a953d))

## [15.4.1](https://github.com/uktrade/platform-tools/compare/15.4.0...15.4.1) (2025-06-25)


### Bug Fixes

* Fix perms and workflows (off-ticket) ([#898](https://github.com/uktrade/platform-tools/issues/898)) ([2c561f2](https://github.com/uktrade/platform-tools/commit/2c561f26084290db23e049482af6ad97a8ea5980))

## [15.4.0](https://github.com/uktrade/platform-tools/compare/15.3.0...15.4.0) (2025-06-25)


### Features

* Update Datadog terraform module with handling of multiple services in platform-config (DBTP-2109) ([#890](https://github.com/uktrade/platform-tools/issues/890)) ([23c2ddd](https://github.com/uktrade/platform-tools/commit/23c2ddd13489ca766ef2dd64a6f9943498bd13e9))


### Bug Fixes

* Add permission to WAF Origin verification secret rotation lambda (off-ticket) ([#896](https://github.com/uktrade/platform-tools/issues/896)) ([041e790](https://github.com/uktrade/platform-tools/commit/041e7908cd29f20c070d3b7abcb9bc6fd92dd0ba))
* Private repos fix codestar connection in buildspec (DBTP-2100) ([#893](https://github.com/uktrade/platform-tools/issues/893)) ([9e058bc](https://github.com/uktrade/platform-tools/commit/9e058bc7a8c2f990bf45b36920fd15b4b5015016))
* Watching ECR pushes where branch name contains a / (DBTP-2124) ([#892](https://github.com/uktrade/platform-tools/issues/892)) ([31f1dac](https://github.com/uktrade/platform-tools/commit/31f1dacc5dce0d9036c2d5cc74a1af5feea1bc1d))

## [15.3.0](https://github.com/uktrade/platform-tools/compare/15.2.2...15.3.0) (2025-06-19)


### Features

* Platform-helper internal repo changes (DBTP-2100) ([#889](https://github.com/uktrade/platform-tools/issues/889)) ([9faad52](https://github.com/uktrade/platform-tools/commit/9faad5250a6fe3c67330359c05a1b9c51a071fc0))


### Bug Fixes

* Retrieve only available codestar connections (DBTP-2000) ([#880](https://github.com/uktrade/platform-tools/issues/880)) ([ef94137](https://github.com/uktrade/platform-tools/commit/ef94137772d728e9806b4746d0a62f4db233842c))

## [15.2.2](https://github.com/uktrade/platform-tools/compare/15.2.1...15.2.2) (2025-06-05)


### Bug Fixes

* Overly permissive kms key policy (DBTP-1341) ([#881](https://github.com/uktrade/platform-tools/issues/881)) ([c4f3f73](https://github.com/uktrade/platform-tools/commit/c4f3f732dcb169505394de900b493d2c646be3b9))

## [15.2.1](https://github.com/uktrade/platform-tools/compare/15.2.0...15.2.1) (2025-06-02)


### Bug Fixes

* Add --force flag to copilot svc deploy (DBTP-2003) ([#877](https://github.com/uktrade/platform-tools/issues/877)) ([26d305c](https://github.com/uktrade/platform-tools/commit/26d305cc4690ef53394bae24abe36f066eb47db6))
* Deploy specific commit tag (DBTP-1824) ([#879](https://github.com/uktrade/platform-tools/issues/879)) ([a1930ca](https://github.com/uktrade/platform-tools/commit/a1930ca5883a25a06dd303e5921975767c52591f))
* Plans fail validation (DBTP-2061) ([#876](https://github.com/uktrade/platform-tools/issues/876)) ([cc6d066](https://github.com/uktrade/platform-tools/commit/cc6d066197975a9201efa0d2cfd572ec13475f44))

## [15.2.0](https://github.com/uktrade/platform-tools/compare/15.1.0...15.2.0) (2025-05-22)


### Features

* Add repository URL to Datadog service metadata (DBTP-1919) ([#869](https://github.com/uktrade/platform-tools/issues/869)) ([0064054](https://github.com/uktrade/platform-tools/commit/00640549a20fb1cbceee4568371815f7f41635fd))
* Terraform conduit without copilot (DBTP-1927) ([#872](https://github.com/uktrade/platform-tools/issues/872)) ([d8173cb](https://github.com/uktrade/platform-tools/commit/d8173cb28a572055dffd8bacb8dc32dcfe37abed))


### Bug Fixes

* ECR repo tag mismatch (DBTP-2071) ([#875](https://github.com/uktrade/platform-tools/issues/875)) ([b0111de](https://github.com/uktrade/platform-tools/commit/b0111defa12cac07ae4862dca486283d09a562bf))

## [15.1.0](https://github.com/uktrade/platform-tools/compare/15.0.0...15.1.0) (2025-04-30)


### Features

* Retrieve python-requests lambda layer & assign to lambda function (DBTP-1915) ([#862](https://github.com/uktrade/platform-tools/issues/862)) ([ca4d2cb](https://github.com/uktrade/platform-tools/commit/ca4d2cb703c505a02746dac70be7dc1cc44a3a8c))

## [15.0.0](https://github.com/uktrade/platform-tools/compare/14.2.0...15.0.0) (2025-04-24)


### ⚠ BREAKING CHANGES

* Sort list of subnets for Opensearch (DBTP-1994) ([#856](https://github.com/uktrade/platform-tools/issues/856))

### Bug Fixes

* Do not validate config in the version command (DBTP-2016) ([#867](https://github.com/uktrade/platform-tools/issues/867)) ([5ca2ce5](https://github.com/uktrade/platform-tools/commit/5ca2ce5431202f4d94f87c63181c04c327852f4d))
* Sort list of subnets for Opensearch (DBTP-1994) ([#856](https://github.com/uktrade/platform-tools/issues/856)) ([019cefa](https://github.com/uktrade/platform-tools/commit/019cefab6d3ec172e9b012e0bb6708449e84e86b))


### Features

* Restrict trust policies for CodePipeline & CodeBuild IAM roles (DBTP-1945) ([#852](https://github.com/uktrade/platform-tools/issues/852)) ([d0e00bf](https://github.com/uktrade/platform-tools/commit/d0e00bfaa8680a3c2f5955a077c349b0db129486))

## [14.2.0](https://github.com/uktrade/platform-tools/compare/14.1.1...14.2.0) (2025-04-23)


### Features

* Deprecate platform helper notify environment progress (DBTP-1221) ([#842](https://github.com/uktrade/platform-tools/issues/842)) ([167f235](https://github.com/uktrade/platform-tools/commit/167f23591f26c3bcb1f4fd8a3218140e8f17e744))


### Bug Fixes

* Add in moving major and minor version tags to the release (DBTP-1939) ([#861](https://github.com/uktrade/platform-tools/issues/861)) ([4e8f558](https://github.com/uktrade/platform-tools/commit/4e8f5586aa69aff5a013592516faab4b5f641141))
* Add missing ECR policy (DBTP-1837) ([#857](https://github.com/uktrade/platform-tools/issues/857)) ([8add310](https://github.com/uktrade/platform-tools/commit/8add310b471417541f119ff3c2ae4cd37c626e5a))

## [14.1.1](https://github.com/uktrade/platform-tools/compare/14.1.0...14.1.1) (2025-04-17)


### Bug Fixes

* Reinstate version command (DBTP-2006) ([#858](https://github.com/uktrade/platform-tools/issues/858)) ([eec2de7](https://github.com/uktrade/platform-tools/commit/eec2de700a994e509ea696a349c5ba7501cbb444))

## [14.1.0](https://github.com/uktrade/platform-tools/compare/14.0.0...14.1.0) (2025-04-16)


### Features

* Python 3.13 support (off-ticket) ([#850](https://github.com/uktrade/platform-tools/issues/850)) ([1370c85](https://github.com/uktrade/platform-tools/commit/1370c85fe01ec7c48f86508ad24d7072fb9c2186))
* Updates to software catalog service names (DBTP-1999) ([#855](https://github.com/uktrade/platform-tools/issues/855)) ([65d84a3](https://github.com/uktrade/platform-tools/commit/65d84a32159a3f0de0ced7716d47bfb7927806af))


### Bug Fixes

* Fix error parsing platform-helper version number (off-ticket) ([#854](https://github.com/uktrade/platform-tools/issues/854)) ([ba62201](https://github.com/uktrade/platform-tools/commit/ba622015c57ff29c1af0d2d6a5370278f7edaa9c))

## [14.0.0](https://github.com/uktrade/platform-tools/compare/13.4.1...14.0.0) (2025-04-15)


### ⚠ BREAKING CHANGES

* Force version 14.0.0 (DBTP-1842) ([#845](https://github.com/uktrade/platform-tools/issues/845))

### Features

* Add env var override to pipeline generate (DBTP-1842) ([#846](https://github.com/uktrade/platform-tools/issues/846)) ([e824764](https://github.com/uktrade/platform-tools/commit/e824764b90bab0ee1ef20fd42de151596e60d81a))
* Add env var version override (DBTP-1578) ([#849](https://github.com/uktrade/platform-tools/issues/849)) ([480db28](https://github.com/uktrade/platform-tools/commit/480db280d69767b7c2ffac757e010aa38315698b))
* Allow `codebase build` to be run outside the application repository (off-ticket) ([#809](https://github.com/uktrade/platform-tools/issues/809)) ([5ec3bdf](https://github.com/uktrade/platform-tools/commit/5ec3bdf7c8aced0fc45c2bb9e6db7f124fceca7e))
* Force version 14.0.0 (DBTP-1842) ([#845](https://github.com/uktrade/platform-tools/issues/845)) ([4b5dc1e](https://github.com/uktrade/platform-tools/commit/4b5dc1ef96f1a80c67ef7cfd067ed220dbcc2be9))
* Merge in terraform-platform-modules (DBTP-1842) ([#792](https://github.com/uktrade/platform-tools/issues/792)) ([32b1ce0](https://github.com/uktrade/platform-tools/commit/32b1ce098e0bc8d37e8cc41f8bd258c5b8714ea0))


### Bug Fixes

* Correct Redis subscription filter naming (DBTP-1920) ([#847](https://github.com/uktrade/platform-tools/issues/847)) ([e872be9](https://github.com/uktrade/platform-tools/commit/e872be9f967094be6fad5df902f024d39d1148df))
* Removed unnecessary 'null' from empty values in platform-config. (DBTP-1952) ([#848](https://github.com/uktrade/platform-tools/issues/848)) ([c261a8e](https://github.com/uktrade/platform-tools/commit/c261a8e1b754c63842d496f504a0bcdc032f6167))

## [13.4.1](https://github.com/uktrade/platform-tools/compare/13.4.0...13.4.1) (2025-04-04)


### Bug Fixes

* Maintenance Page - Listener Rule cannot have more than 5 conditions (DBTP-1975) ([#836](https://github.com/uktrade/platform-tools/issues/836)) ([8d4d0cb](https://github.com/uktrade/platform-tools/commit/8d4d0cba11f02e817f672a2cf7458b5faea1465c))

## [13.4.0](https://github.com/uktrade/platform-tools/compare/13.3.0...13.4.0) (2025-04-02)


### Features

* Allow manual releases based on image reference (DBTP-1165) ([#807](https://github.com/uktrade/platform-tools/issues/807)) ([1a029a1](https://github.com/uktrade/platform-tools/commit/1a029a1d97973e07baac25e3781ec9ee5cbf2cdb))

## [13.3.0](https://github.com/uktrade/platform-tools/compare/13.2.0...13.3.0) (2025-03-31)


### Features

* Add deploy repository branch to pipeline generate (DBTP-1896) ([#814](https://github.com/uktrade/platform-tools/issues/814)) ([f4e91b2](https://github.com/uktrade/platform-tools/commit/f4e91b2a43be784b02a2e6308cdac4a8c6b8a796))
* Add new field for Datadog ticket (DBTP-1879) ([#823](https://github.com/uktrade/platform-tools/issues/823)) ([2465b1c](https://github.com/uktrade/platform-tools/commit/2465b1cb4860ac6bbd0a4faf884666a4781a4f8b))
* Allow command options to be set via environment variables (off-ticket) ([#819](https://github.com/uktrade/platform-tools/issues/819)) ([d79deb0](https://github.com/uktrade/platform-tools/commit/d79deb04a5ad0e38dfea1df91837beaee419fbb8))


### Bug Fixes

* Correctly resolve versions in config validate table output (off-ticket) ([#818](https://github.com/uktrade/platform-tools/issues/818)) ([d5bf3ff](https://github.com/uktrade/platform-tools/commit/d5bf3fff7a58fcf60a570495ed568cc77aad8b83))
* From and to account properties no longer required (DBTP-1847) ([#825](https://github.com/uktrade/platform-tools/issues/825)) ([5fa037d](https://github.com/uktrade/platform-tools/commit/5fa037da3bc587b1db61a4746f9475345ae83319))
* Initialise missing parameter provider for codebase commands (off-ticket) ([#812](https://github.com/uktrade/platform-tools/issues/812)) ([7e32663](https://github.com/uktrade/platform-tools/commit/7e326637da0fa2f630b289a9bb5bac59c02ae66e))
* Intermittent failures when calling via requests library (off-ticket) ([#826](https://github.com/uktrade/platform-tools/issues/826)) ([84a22dd](https://github.com/uktrade/platform-tools/commit/84a22dd5234587864b53d68ef6163f4d84147181))
* Update jinja2 for dependabot vulnerability fix ([#804](https://github.com/uktrade/platform-tools/issues/804)) ([66a5959](https://github.com/uktrade/platform-tools/commit/66a59598411349b8abcd4451dbf523dce2c76ac3))


### Documentation

* Add initial contributing guidelines (off-ticket) ([#811](https://github.com/uktrade/platform-tools/issues/811)) ([6c4357d](https://github.com/uktrade/platform-tools/commit/6c4357dcb5e4d245eca7caa2f403de3c498c63e8))
* Correct typo in CONTRIBUTING.md (off-ticket) ([#815](https://github.com/uktrade/platform-tools/issues/815)) ([19e61fe](https://github.com/uktrade/platform-tools/commit/19e61fed7a16cc36e7dce1a24b508efe10315140))

## [13.2.0](https://github.com/uktrade/platform-tools/compare/13.1.2...13.2.0) (2025-03-07)


### Features

* DBTP-1845 Improve Maintenance Page logging ([#790](https://github.com/uktrade/platform-tools/issues/790)) ([9fb3985](https://github.com/uktrade/platform-tools/commit/9fb39854ed31ebcc09dfe71e09ef2de3d02eb72f))


### Bug Fixes

* config validate command - wrong provider injected into PlatformHelperVersioning ([#801](https://github.com/uktrade/platform-tools/issues/801)) ([7a7c36d](https://github.com/uktrade/platform-tools/commit/7a7c36da8d6eab0111386553c64d6ba25bccc6c1))
* DBTP-1804 - Update manual release pipeline name ([#781](https://github.com/uktrade/platform-tools/issues/781)) ([cb571fc](https://github.com/uktrade/platform-tools/commit/cb571fc9985d823801a83440b03fa3f458b85eac))
* mock aws session in copilot tests ([#796](https://github.com/uktrade/platform-tools/issues/796)) ([9ee43b5](https://github.com/uktrade/platform-tools/commit/9ee43b51c9c1718f9e81d0ebe0ed2ce6364cc854))

## [13.1.2](https://github.com/uktrade/platform-tools/compare/13.1.1...13.1.2) (2025-02-26)


### Bug Fixes

* Fix Vulnerable OpenSSL included in cryptography wheels ([#786](https://github.com/uktrade/platform-tools/issues/786)) ([b6f1cb6](https://github.com/uktrade/platform-tools/commit/b6f1cb615fe8f7d59f53cb4330fd16550f710489))
* Fix load balancer tag description limit by chunking ([#784](https://github.com/uktrade/platform-tools/issues/784)) ([3ee9eae](https://github.com/uktrade/platform-tools/commit/3ee9eaece39e1483baf41e6b3d628ca143d76368))

## [13.1.1](https://github.com/uktrade/platform-tools/compare/13.1.0...13.1.1) (2025-02-21)


### Bug Fixes

* DBTP-1700 Deprecate cross_enviroment_service_access application property ([#780](https://github.com/uktrade/platform-tools/issues/780)) ([8a54526](https://github.com/uktrade/platform-tools/commit/8a5452678f71a6ee306db70d2a1c0bf079eca7b6))

## [13.1.0](https://github.com/uktrade/platform-tools/compare/13.0.2...13.1.0) (2025-02-20)


### Features

* add deploy_repository as an optional key to platform-config.yml. ([#762](https://github.com/uktrade/platform-tools/issues/762)) ([9f69b32](https://github.com/uktrade/platform-tools/commit/9f69b324faf1e3f4c18c1ebb582fab0518c9d771))
* DBTP-1788 Add deploy_repository key to codebase pipeline ([#777](https://github.com/uktrade/platform-tools/issues/777)) ([cf4e52a](https://github.com/uktrade/platform-tools/commit/cf4e52a86ba78725d3bd1380fad86ba433b035e6))


### Bug Fixes

* DBTP-1789 - Default pipelines config to empty list ([#772](https://github.com/uktrade/platform-tools/issues/772)) ([f109139](https://github.com/uktrade/platform-tools/commit/f109139b12239b30ec53c83fa220dc3b6e547ca7))
* DBTP-1792 Set FileProvider default in CopilotTemplating ([#769](https://github.com/uktrade/platform-tools/issues/769)) ([81401e6](https://github.com/uktrade/platform-tools/commit/81401e60326126a56c01aa0736789bc9a7ac0f00))
* Use fakefs in test to avoid message changing to 'overwritten' in subsequent test runs ([#775](https://github.com/uktrade/platform-tools/issues/775)) ([433592e](https://github.com/uktrade/platform-tools/commit/433592e1655ac4bcfaf2adc2ae9e1eff80a574b7))

## [13.0.2](https://github.com/uktrade/platform-tools/compare/13.0.1...13.0.2) (2025-02-10)


### Bug Fixes

* DBTP-1387 Fix maintenance page offline command when specifiying a specific service ([#746](https://github.com/uktrade/platform-tools/issues/746)) ([b22630b](https://github.com/uktrade/platform-tools/commit/b22630be5fb4cf2085c2da370e63dcd1ce6dcdc7))
* DBTP-1602 Fix resource renaming bug ([#759](https://github.com/uktrade/platform-tools/issues/759)) ([c968433](https://github.com/uktrade/platform-tools/commit/c968433d2225ca5775263bfbfa2426d856c422f7))
* DBTP-1784: Passing a full path as the first mkfile parameter causes a file not found error ([#768](https://github.com/uktrade/platform-tools/issues/768)) ([ef126c6](https://github.com/uktrade/platform-tools/commit/ef126c680a6d1812df672f39c61c508672f7eb53))
* Delete old manifest before creating json one ([#764](https://github.com/uktrade/platform-tools/issues/764)) ([681d487](https://github.com/uktrade/platform-tools/commit/681d487508d91360d8295e6cb87e0aba27788244))

## [13.0.1](https://github.com/uktrade/platform-tools/compare/13.0.0...13.0.1) (2025-01-31)


### Bug Fixes

* DBPT-1729 - Allows Vpc to be returned without security groups ([#747](https://github.com/uktrade/platform-tools/issues/747)) ([2685797](https://github.com/uktrade/platform-tools/commit/2685797d1e8b25ce2008483e0d33f6cd0627fa8d))

## [13.0.0](https://github.com/uktrade/platform-tools/compare/12.6.0...13.0.0) (2025-01-29)


### ⚠ BREAKING CHANGES

* Update release version 13.0.0 ([#743](https://github.com/uktrade/platform-tools/issues/743))

### Features

* DBTP-1505 Generate terraform codebase pipeline configuration. ([#723](https://github.com/uktrade/platform-tools/issues/723)) ([96c6d7d](https://github.com/uktrade/platform-tools/commit/96c6d7d4c070fa8f9e13ffedc23a86aa7e75d28c))
* Update release version 13.0.0 ([#743](https://github.com/uktrade/platform-tools/issues/743)) ([1eec27f](https://github.com/uktrade/platform-tools/commit/1eec27f0d14b05c722da6c696ddf98d97a4a2cde))


### Bug Fixes

* DBTP-1553  Listener rule cleanup on exception during maintenance page set up ([#737](https://github.com/uktrade/platform-tools/issues/737)) ([bb4a38f](https://github.com/uktrade/platform-tools/commit/bb4a38fe0be53a2943d1bd297d3bbeba1f8cea6c))

## [12.6.0](https://github.com/uktrade/platform-tools/compare/12.5.1...12.6.0) (2025-01-28)


### Features

* DBTP-1635 Add additional S3 source bucket validation  ([#738](https://github.com/uktrade/platform-tools/issues/738)) ([f6f65d4](https://github.com/uktrade/platform-tools/commit/f6f65d4b2e53e80dcf073605f0b975cd01c0236c))


### Bug Fixes

* DBTP-1700 Increase indent on COMMAND.md list ([#739](https://github.com/uktrade/platform-tools/issues/739)) ([9987a20](https://github.com/uktrade/platform-tools/commit/9987a20811f7fc18ba1e07487220b29e059f592d))
* use get_rules_tag_descriptions method to get descriptions ([#730](https://github.com/uktrade/platform-tools/issues/730)) ([e4dc724](https://github.com/uktrade/platform-tools/commit/e4dc7245a1db1048634bacfec791639569a237a2))


### Documentation

* DBTP-1332 Nest commands list for easier navigation ([#734](https://github.com/uktrade/platform-tools/issues/734)) ([d9bbe41](https://github.com/uktrade/platform-tools/commit/d9bbe4182e401a6d331d04ae929ab840dde82be0))

## [12.5.1](https://github.com/uktrade/platform-tools/compare/12.5.0...12.5.1) (2025-01-17)


### Bug Fixes

* DBTP-1644: handle next token when getting services for application ([#721](https://github.com/uktrade/platform-tools/issues/721)) ([b87e532](https://github.com/uktrade/platform-tools/commit/b87e532a7d53ef60bf8939c515bbac0d52cb7438))
* DBTP-1645 - conduit out of memory when querying large data sets ([#726](https://github.com/uktrade/platform-tools/issues/726)) ([d38441a](https://github.com/uktrade/platform-tools/commit/d38441ac9290883f2a0be45594b494b0d923e23f))

## [12.5.0](https://github.com/uktrade/platform-tools/compare/12.4.1...12.5.0) (2025-01-08)


### Features

* S3 cross account policy templating ([#696](https://github.com/uktrade/platform-tools/issues/696)) ([b85fb60](https://github.com/uktrade/platform-tools/commit/b85fb60ad223b93515bf0a5f3fd4ef2a018c9783))


### Bug Fixes

* DBTP-1641 - Add missing postgres plans to validation schema ([#710](https://github.com/uktrade/platform-tools/issues/710)) ([bacee31](https://github.com/uktrade/platform-tools/commit/bacee3189e430458027882e57d5facfcbf65ed90))
* fix for the bug introduced during merging a conflict in the previous PR ([#707](https://github.com/uktrade/platform-tools/issues/707)) ([ab9f0ab](https://github.com/uktrade/platform-tools/commit/ab9f0abae6ac6f0aa19462196871cd783c877bf0))
* Update dependencies to fix flaky E2E test ([#711](https://github.com/uktrade/platform-tools/issues/711)) ([3e4ac8a](https://github.com/uktrade/platform-tools/commit/3e4ac8aca348e4ee0b5aa9afc3b751fc15282be5))

## [12.4.1](https://github.com/uktrade/platform-tools/compare/12.4.0...12.4.1) (2024-12-11)


### Bug Fixes

* DBTP-1290 - fix red herring "Not a Git repository" error ([#682](https://github.com/uktrade/platform-tools/issues/682)) ([bbc7dcd](https://github.com/uktrade/platform-tools/commit/bbc7dcdfa1a47a92ed86126526d509ad8d5897eb))
* DBTP-1509 Correct link to maintenance pages instructions ([#686](https://github.com/uktrade/platform-tools/issues/686)) ([58aca89](https://github.com/uktrade/platform-tools/commit/58aca89a46207d4494a3981e0b678d0a43fef960))
* DBTP-1605 adding new key for parameter ([#690](https://github.com/uktrade/platform-tools/issues/690)) ([93a0a94](https://github.com/uktrade/platform-tools/commit/93a0a9476a09e7a1d15154df0233f28240634ec5))
* DBTP-1605 checking new param ([#689](https://github.com/uktrade/platform-tools/issues/689)) ([b7ef4a4](https://github.com/uktrade/platform-tools/commit/b7ef4a4a080e6857a777ac80df749665aa5ff30a))


### Documentation

* Correct entry in changelog ([#674](https://github.com/uktrade/platform-tools/issues/674)) ([cb0832d](https://github.com/uktrade/platform-tools/commit/cb0832de64efc556f3c812a3f4291f8e45fccb70))

## [12.4.0](https://github.com/uktrade/platform-tools/compare/12.3.0...12.4.0) (2024-12-06)


### Features

* DBTP-1568 - Add s3 support for cross environment service access ([#654](https://github.com/uktrade/platform-tools/issues/654)) ([7e1d75f](https://github.com/uktrade/platform-tools/commit/7e1d75f95cacb68e01f0f62448359166509c20b0))


### Bug Fixes

* DBTP-1498 - Add option for database dump filename ([#681](https://github.com/uktrade/platform-tools/issues/681)) ([d06ddcc](https://github.com/uktrade/platform-tools/commit/d06ddcc0253a76950f54b881af84be14b0981b66))
* DBTP-1498 - Add validation for database copy pipeline ([#683](https://github.com/uktrade/platform-tools/issues/683)) ([cda1e7b](https://github.com/uktrade/platform-tools/commit/cda1e7bc9daa1732e9032c7d6566716e3151b961))


### Documentation

* Document new dbt-platform-helper architecture ([#669](https://github.com/uktrade/platform-tools/issues/669)) ([ae4862d](https://github.com/uktrade/platform-tools/commit/ae4862da9e3e3d39c82c99222fa21450191f260a))

## [12.3.0](https://github.com/uktrade/platform-tools/compare/12.2.4...12.3.0) (2024-12-03)


### Features

* DBTP-1299 - Cross account database copy ([#657](https://github.com/uktrade/platform-tools/issues/657)) ([7d35599](https://github.com/uktrade/platform-tools/commit/7d35599533b55f15fb08801c50ce538a8a32b847))


### Refactor

* Improving provider structure and exception handling" ([#670](https://github.com/uktrade/platform-tools/issues/670)) ([331e8b8](https://github.com/uktrade/platform-tools/commit/331e8b89d60fec4e29a9ea4473ffa44cba8e92c7))

## [12.2.4](https://github.com/uktrade/platform-tools/compare/12.2.3...12.2.4) (2024-12-02)


### Bug Fixes

* DBTP-1572 - Fix _validate_exension_supported_versions incorrectly raising an error when no version is supplied ([#660](https://github.com/uktrade/platform-tools/issues/660)) ([2ce98bf](https://github.com/uktrade/platform-tools/commit/2ce98bfdcd22b880867306e3181f4815e46c6acb))

## [12.2.3](https://github.com/uktrade/platform-tools/compare/12.2.2...12.2.3) (2024-11-29)


### Bug Fixes

* DBTP-1524 Make subnet order from environment generate match CloudFormation exports ([#665](https://github.com/uktrade/platform-tools/issues/665)) ([f0f561b](https://github.com/uktrade/platform-tools/commit/f0f561beba2239f757fec62cd530483432bb953b))

## [12.2.2](https://github.com/uktrade/platform-tools/compare/12.2.1...12.2.2) (2024-11-26)


### Bug Fixes

* Fixing json loads ([#664](https://github.com/uktrade/platform-tools/issues/664)) ([46eddff](https://github.com/uktrade/platform-tools/commit/46eddff14ba2460ebe4beee1378ac75b617a8821))

## [12.2.1](https://github.com/uktrade/platform-tools/compare/12.2.0...12.2.1) (2024-11-26)


### Miscellaneous Chores

* Don't install poetry in Dockerfile.debian ([#655](https://github.com/uktrade/platform-tools/issues/655)) ([9ad8c67](https://github.com/uktrade/platform-tools/commit/9ad8c67d8abc8ad61a4123bb90d361b3e26eacd3))

## [12.2.0](https://github.com/uktrade/platform-tools/compare/12.1.0...12.2.0) (2024-11-26)


### Features

* DBTP-1395 Add validation for new slack alert channel Id that will be set in &lt;application&gt;-alb in platform-config file ([#635](https://github.com/uktrade/platform-tools/issues/635)) ([729c082](https://github.com/uktrade/platform-tools/commit/729c0821bdbc96f49c832a79bf2211475a737bf9))
* DBTP-1568 - Add s3 support for external role access ([#652](https://github.com/uktrade/platform-tools/issues/652)) ([02bebd6](https://github.com/uktrade/platform-tools/commit/02bebd6d331fd8a10cb317460a91634c5745b462))


### Bug Fixes

* DBTP-1577 Fix conduit (ecs) exec race condition  ([#656](https://github.com/uktrade/platform-tools/issues/656)) ([22eafa0](https://github.com/uktrade/platform-tools/commit/22eafa0c8388b3132663d953bf97c85887c94999))

## [12.1.0](https://github.com/uktrade/platform-tools/compare/12.0.2...12.1.0) (2024-11-21)


### Features

* DBTP-1380 Get Opensearch/Redis versions from AWS API - Platform-tools changes/Caching of AWS API calls ([#624](https://github.com/uktrade/platform-tools/issues/624)) ([72d0dd7](https://github.com/uktrade/platform-tools/commit/72d0dd70396a4632e5cb5b1f6c80b2df772a89ad))
* DBTP-1434 - CDN cache policy ([#642](https://github.com/uktrade/platform-tools/issues/642)) ([8cc2c0c](https://github.com/uktrade/platform-tools/commit/8cc2c0caf137889115c9d84c1c9895dae2a808c9))


### Reverts

* DBTP-1520 refactor conduit command ([#647](https://github.com/uktrade/platform-tools/issues/647)) ([7b56c5e](https://github.com/uktrade/platform-tools/commit/7b56c5e1a4324fbfb2585877dd38c4857c1544cc))

## [12.0.2](https://github.com/uktrade/platform-tools/compare/12.0.1...12.0.2) (2024-11-13)


### Bug Fixes

* DBTP-1534 - Removed autocompletion for the version get-platform-helper-for-project ([#631](https://github.com/uktrade/platform-tools/issues/631)) ([6da392b](https://github.com/uktrade/platform-tools/commit/6da392b2d5d3d00e5277cba69e69f837d3a3bcc8))

## [12.0.1](https://github.com/uktrade/platform-tools/compare/12.0.0...12.0.1) (2024-11-13)


### Bug Fixes

* DBTP-1548 - Maintenance page listener rules can be based on both CIDR range or IP in EGRESS_IP ssm parameter ([#625](https://github.com/uktrade/platform-tools/issues/625)) ([6712e9b](https://github.com/uktrade/platform-tools/commit/6712e9b1c12aca0bdc68f09e85b6212b7a4e1ee8))

## [12.0.0](https://github.com/uktrade/platform-tools/compare/11.4.0...12.0.0) (2024-11-11)


### ⚠ BREAKING CHANGES

* DBTP-1002 Remove support for 100% AWS Copilot version of DBT Platform ([#621](https://github.com/uktrade/platform-tools/issues/621))

#### Upgrade path

We have moved the last application off the fully AWS Copilot version of the DBT Platform Tooling. So whilst this is technically a breaking change, no action should be required on your part to upgrade from the previous major version.

### Features

* DBTP-1002 Remove support for 100% AWS Copilot version of DBT Platform ([#621](https://github.com/uktrade/platform-tools/issues/621)) ([c7a223c](https://github.com/uktrade/platform-tools/commit/c7a223c44467807eab4f68de1ee11fbc4f9b0a21))

## [11.4.0](https://github.com/uktrade/platform-tools/compare/11.3.0...11.4.0) (2024-11-08)


### Features

* DBTP-1109 Fall back on profile_account_id when trying to match account id to profile name. ([#626](https://github.com/uktrade/platform-tools/issues/626)) ([0694775](https://github.com/uktrade/platform-tools/commit/069477584930961798bf5a42ebf6c5aec60dde21))


### Documentation

* DBTP-1511 Link to Codecov in unit tests section of README ([#627](https://github.com/uktrade/platform-tools/issues/627)) ([3179945](https://github.com/uktrade/platform-tools/commit/3179945980e0fafaf94f5141abbda80cafc871bf))

## [11.3.0](https://github.com/uktrade/platform-tools/compare/11.2.0...11.3.0) (2024-11-05)


### Features

* DBTP-1431 Add validation for CDN timeout ([#609](https://github.com/uktrade/platform-tools/issues/609)) ([66a21c6](https://github.com/uktrade/platform-tools/commit/66a21c622937f7a2fc05caa75714a90ad1d82be0))

## [11.2.0](https://github.com/uktrade/platform-tools/compare/11.1.0...11.2.0) (2024-11-04)


### Features

* DBTP-1071 Generate terraform config for environment pipeline ([#611](https://github.com/uktrade/platform-tools/issues/611)) ([237fb35](https://github.com/uktrade/platform-tools/commit/237fb35fe06df7fd13e93419d282dc067187d952))


### Documentation

* Call out the offline command fix in the changelog ([#613](https://github.com/uktrade/platform-tools/issues/613)) ([e2a6396](https://github.com/uktrade/platform-tools/commit/e2a63961260d3b60a1ae9aa99a1bd06927e98ae9))

## [11.1.0](https://github.com/uktrade/platform-tools/compare/11.0.1...11.1.0) (2024-10-30)


### Features

* DBTP-1159 Add validation for duplicate entries in platform-config.yml ([#604](https://github.com/uktrade/platform-tools/issues/604)) ([d00e143](https://github.com/uktrade/platform-tools/commit/d00e143ecaa9e86645563d996ed79779cae52597))
* DBTP-1215 Improve error message when AWS profile not set ([#607](https://github.com/uktrade/platform-tools/issues/607)) ([beb0e7f](https://github.com/uktrade/platform-tools/commit/beb0e7f12013f035a1ffe2796a22b2a1bc70ed5f))
* Delete data dump from S3 after data load has been successful ([#600](https://github.com/uktrade/platform-tools/issues/600)) ([410cd56](https://github.com/uktrade/platform-tools/commit/410cd5673eccce5855d03b4f0cbb4d6c1377085a))


### Bug Fixes

* Fix issue with offline command resulting in 'CreateRule operation: Priority '100' is currently in use' error


### Documentation

* Add a note about regression/integration testing to the README.md ([#612](https://github.com/uktrade/platform-tools/issues/612)) ([d219356](https://github.com/uktrade/platform-tools/commit/d219356e41efb3b6eab3950a921aaf6e5b3b7d9c))

## [11.0.1](https://github.com/uktrade/platform-tools/compare/11.0.0...11.0.1) (2024-10-22)


### Bug Fixes

* Update dependencies ([#602](https://github.com/uktrade/platform-tools/issues/602)) ([a07050b](https://github.com/uktrade/platform-tools/commit/a07050b9cad2cf5e6eb0b4966c086e8a7996cce9))

## [11.0.0](https://github.com/uktrade/platform-tools/compare/10.11.3...11.0.0) (2024-10-16)


### ⚠ BREAKING CHANGES

* Implement a data copy command that copies data cross-VPC ([#565](https://github.com/uktrade/platform-tools/issues/565))

NOTE: This removes the previous `platform-helper database copy` command. Instructions for use of the replacement `dump` and `load` commands can be found here: https://platform.readme.trade.gov.uk/reference/copy-a-database-between-environments/

### Features

* DBTP-1110 support cdn configuration ([#596](https://github.com/uktrade/platform-tools/issues/596)) ([fd73517](https://github.com/uktrade/platform-tools/commit/fd73517512e1769285874dc3ca340dc4ebd8eefb))
* Implement a data copy command that copies data cross-VPC ([#565](https://github.com/uktrade/platform-tools/issues/565)) ([d9037e5](https://github.com/uktrade/platform-tools/commit/d9037e5f32071c7a6ed41dc4d1e697a3bd44b40e))

## [10.11.3](https://github.com/uktrade/platform-tools/compare/10.11.2...10.11.3) (2024-10-02)


### Bug Fixes

* DBTP-1373 - Handle SchemaErrors from platform config validation gracefully ([#584](https://github.com/uktrade/platform-tools/issues/584)) ([8324049](https://github.com/uktrade/platform-tools/commit/83240491fede3130c5c4d338029bb139bf7d2ef0))
* DBTP-1375 - platform helper version get-platform-helper-for-project no longer validates config ([#575](https://github.com/uktrade/platform-tools/issues/575)) ([f62c25d](https://github.com/uktrade/platform-tools/commit/f62c25d5fcb218c1668be1a7043ca45745c7c03b))
* fix typo ([#591](https://github.com/uktrade/platform-tools/issues/591)) ([8f48dd3](https://github.com/uktrade/platform-tools/commit/8f48dd3dc6449045add87215483a625290b21484))

## [10.11.2](https://github.com/uktrade/platform-tools/compare/10.11.1...10.11.2) (2024-09-26)


### Bug Fixes

* DBTP-1382 Fix conduit session KMS access permissions ([#583](https://github.com/uktrade/platform-tools/issues/583)) ([fc3051e](https://github.com/uktrade/platform-tools/commit/fc3051e4c9591a0a87cc28dab7f413ca4acde9c1))
* Restrict regression test alerts to toolspr environment ([#581](https://github.com/uktrade/platform-tools/issues/581)) ([d40f50f](https://github.com/uktrade/platform-tools/commit/d40f50fb9c8b4c552f223e97b31454e3afc302d7))

## [10.11.1](https://github.com/uktrade/platform-tools/compare/10.11.0...10.11.1) (2024-09-24)


### Bug Fixes

* DBTP-1392 Allow codebase pipelines to codestar-connections:GetConnectionToken ([#579](https://github.com/uktrade/platform-tools/issues/579)) ([bef6864](https://github.com/uktrade/platform-tools/commit/bef6864a1ca1dea13532a85fd4142f59a4538546))

## [10.11.0](https://github.com/uktrade/platform-tools/compare/10.10.0...10.11.0) (2024-09-23)


### Features

* **copilot-bootstrap:** enable pingdom health checks ([#573](https://github.com/uktrade/platform-tools/issues/573)) ([e063c3b](https://github.com/uktrade/platform-tools/commit/e063c3b52bc89a8fead1b44922dc4b97ba0c8bbb))
* dbtp 1202 add cdn ([#562](https://github.com/uktrade/platform-tools/issues/562)) ([b825bdf](https://github.com/uktrade/platform-tools/commit/b825bdfa065e8b302bcefa37cffb4ccb42d40cce))
* **nginx-proxy:** support proxying websocket connections ([#571](https://github.com/uktrade/platform-tools/issues/571)) ([40fbc65](https://github.com/uktrade/platform-tools/commit/40fbc6563178591c7f51a9ed45829c027a91b957))


### Bug Fixes

* Add source ip rule to maintenance pages ([#574](https://github.com/uktrade/platform-tools/issues/574)) ([1e6aa29](https://github.com/uktrade/platform-tools/commit/1e6aa291d85cda78bb592341a66eb66c8d8ea6b0))
* Addressing workflow bug in DBTP-1083 ([#577](https://github.com/uktrade/platform-tools/issues/577)) ([2fb1705](https://github.com/uktrade/platform-tools/commit/2fb1705e453ed017a4642192f0ee0ca36f9a8f65))
* DBTP-1282 allow for explicit settings of PUB_PATH_LIST ([#561](https://github.com/uktrade/platform-tools/issues/561)) ([2c41170](https://github.com/uktrade/platform-tools/commit/2c4117099fa5e48cc2b94ad7daf5e8c04bff8138))
* ensure delete_listener_rule deletes multiple rules with same name ([#578](https://github.com/uktrade/platform-tools/issues/578)) ([8b2665d](https://github.com/uktrade/platform-tools/commit/8b2665d124f1a9ad560caf89666a131540027932))
* ensure online command removes all rule types ([#576](https://github.com/uktrade/platform-tools/issues/576)) ([f36f22a](https://github.com/uktrade/platform-tools/commit/f36f22a7b21a229a9ddbe03bc52dd9f043493e62))
* Small fix that allows you to generate environment config without chan… ([#568](https://github.com/uktrade/platform-tools/issues/568)) ([8133855](https://github.com/uktrade/platform-tools/commit/813385597729dd2ed35e449f3e83a05986214c19))

## [10.10.0](https://github.com/uktrade/platform-tools/compare/10.9.1...10.10.0) (2024-09-12)


### Features

* DBTP 1162 support hosting static sites on s3 ([#555](https://github.com/uktrade/platform-tools/issues/555)) ([4e47ea0](https://github.com/uktrade/platform-tools/commit/4e47ea0697e49e7b43467fbeca48af2995bd6ccf))

## [10.9.1](https://github.com/uktrade/platform-tools/compare/10.9.0...10.9.1) (2024-09-11)


### Bug Fixes

* DBTP-1331 Ensure environment generate retrieves correct certificate for load balancer ([#556](https://github.com/uktrade/platform-tools/issues/556)) ([0830410](https://github.com/uktrade/platform-tools/commit/0830410581b66f032c3f95a796ddb089f8454823))

## [10.9.0](https://github.com/uktrade/platform-tools/compare/10.8.1...10.9.0) (2024-09-10)


### Features

* DBTP-1301 - provide cross account s3 to s3 data migration permissions ([#540](https://github.com/uktrade/platform-tools/issues/540)) ([8e9cea5](https://github.com/uktrade/platform-tools/commit/8e9cea5a48f6f8cf04a4c845d7bf85873126eb60))

## [10.8.1](https://github.com/uktrade/platform-tools/compare/10.8.0...10.8.1) (2024-09-05)


### Bug Fixes

* add medium-ha postgres plan ([#551](https://github.com/uktrade/platform-tools/issues/551)) ([72bb681](https://github.com/uktrade/platform-tools/commit/72bb6816ce0ab196f19b6e386cab3f0c931bbc2d))

## [10.8.0](https://github.com/uktrade/platform-tools/compare/10.7.4...10.8.0) (2024-09-05)


### Features

* DBTP-1001 Add optional deploy_repository_branch to the codebase pipeline config ([#545](https://github.com/uktrade/platform-tools/issues/545)) ([e5c5235](https://github.com/uktrade/platform-tools/commit/e5c5235fafadab89e886084e867c8aa7c98c2945))
* DBTP-1346 Add special characters & urlencode password parameters to OpenSearch validation ([#549](https://github.com/uktrade/platform-tools/issues/549)) ([1b069af](https://github.com/uktrade/platform-tools/commit/1b069affc93551f0b716757346fddfca7bc7ab05))

## [10.7.4](https://github.com/uktrade/platform-tools/compare/10.7.3...10.7.4) (2024-08-29)


### Bug Fixes

* Use tag-latest for ci-image-builder ([#543](https://github.com/uktrade/platform-tools/issues/543)) ([a4340de](https://github.com/uktrade/platform-tools/commit/a4340dec73b6800fafcf19fb32824561e1b757b9))

## [10.7.3](https://github.com/uktrade/platform-tools/compare/10.7.2...10.7.3) (2024-08-28)


### Bug Fixes

* DBTP-1323 Broken `platform-helper codebase \*` commands ([#542](https://github.com/uktrade/platform-tools/issues/542)) ([fd0e185](https://github.com/uktrade/platform-tools/commit/fd0e1857f4343e42ab260a10858e7a343cc95551))
* S3 bucket KMS Key lookup when environments are in multiple AWS ac… ([#536](https://github.com/uktrade/platform-tools/issues/536)) ([960557d](https://github.com/uktrade/platform-tools/commit/960557debe894d9dad78ffd83caf43086065d48e))

## [10.7.2](https://github.com/uktrade/platform-tools/compare/10.7.1...10.7.2) (2024-08-22)


### Bug Fixes

* Replace .platform-helper-version check in buildspec ([#538](https://github.com/uktrade/platform-tools/issues/538)) ([6764c6c](https://github.com/uktrade/platform-tools/commit/6764c6c2a8412aff8fe3573e7eebed61a0fbd977))

## [10.7.1](https://github.com/uktrade/platform-tools/compare/10.7.0...10.7.1) (2024-08-19)


### Bug Fixes

* DBTP-1294 Allow any environment deployment by deploy codebuild job ([#528](https://github.com/uktrade/platform-tools/issues/528)) ([3fad07a](https://github.com/uktrade/platform-tools/commit/3fad07aabe8e7cc75e2003f6dc1cd606f45c19c8))

## [10.7.0](https://github.com/uktrade/platform-tools/compare/10.6.1...10.7.0) (2024-08-19)


### Features

* Allow override of platform-helper version in regression pipeline ([#527](https://github.com/uktrade/platform-tools/issues/527)) ([5241adf](https://github.com/uktrade/platform-tools/commit/5241adf72108054dd7d17278ec1c5828c6be1358))


### Bug Fixes

* add a policy to allow services to access global SSM parameters ([#531](https://github.com/uktrade/platform-tools/issues/531)) ([6fb9795](https://github.com/uktrade/platform-tools/commit/6fb9795cbf56963af8483ec018c16771f351390a))

## [10.6.1](https://github.com/uktrade/platform-tools/compare/10.6.0...10.6.1) (2024-08-12)


### Bug Fixes

* Add target environment override to smoke tests ([#524](https://github.com/uktrade/platform-tools/issues/524)) ([5edc1c2](https://github.com/uktrade/platform-tools/commit/5edc1c29204567f60cedbf30670ef763a2470753))
* DBTP-1180 - list all latest images tagged as commits ([#529](https://github.com/uktrade/platform-tools/issues/529)) ([12c3d5d](https://github.com/uktrade/platform-tools/commit/12c3d5d97dacd09b75c58a3d50e4808ae632c83b))
* DBTP-1207 - align extensions module name ([#530](https://github.com/uktrade/platform-tools/issues/530)) ([3511c42](https://github.com/uktrade/platform-tools/commit/3511c424e8cc47e69aee05276f873dff02f6e6f4))

## [10.6.0](https://github.com/uktrade/platform-tools/compare/10.5.0...10.6.0) (2024-08-02)


### Features

* DBTP-1151 Add submodules script to pre_build.sh template ([#516](https://github.com/uktrade/platform-tools/issues/516)) ([e7ae76a](https://github.com/uktrade/platform-tools/commit/e7ae76abe6cbdf1682c6abb45128bdbf84d566a1))
* DBTP-1154 add the prometheus prod service policy by default ([#509](https://github.com/uktrade/platform-tools/issues/509)) ([35f52f7](https://github.com/uktrade/platform-tools/commit/35f52f71338d76071448c7294938616159390212))


### Bug Fixes

* correct conduit log group name ([#523](https://github.com/uktrade/platform-tools/issues/523)) ([acd233c](https://github.com/uktrade/platform-tools/commit/acd233cacba88fa01b28ba11d9166fbce8f1a718))
* DBTP-1236 - Fix codebase deploy to multiple environments ([#517](https://github.com/uktrade/platform-tools/issues/517)) ([be3ba7c](https://github.com/uktrade/platform-tools/commit/be3ba7c6fc287257846d332dba03c0257d32af76))
* DBTP-1265 fix platform helper version file missing ([#521](https://github.com/uktrade/platform-tools/issues/521)) ([04adf14](https://github.com/uktrade/platform-tools/commit/04adf146673759cc68b943a8827ff4d53eb8aaa6))

## [10.5.0](https://github.com/uktrade/platform-tools/compare/10.4.0...10.5.0) (2024-07-30)


### Features

* Add ability to override the terraform-platform-modules version in the platform-config.yml file. ([#504](https://github.com/uktrade/platform-tools/issues/504)) ([4dbb314](https://github.com/uktrade/platform-tools/commit/4dbb314e5156e451630b0336c4ef9ee08a292449))
* DBTP-1137 Add parameter to environment pipeline to allow triggering of other pipeline ([#515](https://github.com/uktrade/platform-tools/issues/515)) ([832b463](https://github.com/uktrade/platform-tools/commit/832b463fcfb6607cf1477111da767a4eba9f3052))


### Bug Fixes

* Add trailing new lines to some auto generated files ([#512](https://github.com/uktrade/platform-tools/issues/512)) ([d5454ca](https://github.com/uktrade/platform-tools/commit/d5454ca0a2e011adcc80b98f088b31c8db11894a))
* DBTP-1044 as a developer when i enable a maintenance page i should still be able to access the service (PT. 2) ([#473](https://github.com/uktrade/platform-tools/issues/473)) ([8ce58b3](https://github.com/uktrade/platform-tools/commit/8ce58b3152e5c79cdbfa74a0f4c67e1e6fc856b8))
* DBTP-1152 - slack notifications work when GitHub-Hookshot triggers build ([#501](https://github.com/uktrade/platform-tools/issues/501)) ([71c1c20](https://github.com/uktrade/platform-tools/commit/71c1c20ad73ece2fd34945a5beb458b3eb8251fc))


### Documentation

* Correct introductory paragraph on the Platform Helper README.md ([#513](https://github.com/uktrade/platform-tools/issues/513)) ([20285ac](https://github.com/uktrade/platform-tools/commit/20285ac5f48de68f0b76f6b4d60b9e12b482d451))
* Update regression tests documentation ([#507](https://github.com/uktrade/platform-tools/issues/507)) ([5746e3a](https://github.com/uktrade/platform-tools/commit/5746e3a1b8eab160162ad693ae831f4e0ede7dd6))

## [10.4.0](https://github.com/uktrade/platform-tools/compare/10.3.0...10.4.0) (2024-07-16)


### Features

* DBTP-1109 - Add command to copy data ([#488](https://github.com/uktrade/platform-tools/issues/488)) ([825a68b](https://github.com/uktrade/platform-tools/commit/825a68bd7b3f6526abae4423108cfdb67f01f5c2))
* DBTP-1133 Add option to specify terraform-platform-modules version on the platform-helper environment generate command ([#503](https://github.com/uktrade/platform-tools/issues/503)) ([521a1fb](https://github.com/uktrade/platform-tools/commit/521a1fbe3699a9ee48f0f70b0eb7436478c01b31))


### Bug Fixes

* DBPT-1128 Connection Error when connecting to Redis via Conduit ([#498](https://github.com/uktrade/platform-tools/issues/498)) ([330cc14](https://github.com/uktrade/platform-tools/commit/330cc14d161fff1441d4b1c89bfc6442c81fc7cf))
* test_validation.py::test_validate_success runs against all resources in the fixture ([#493](https://github.com/uktrade/platform-tools/issues/493)) ([1206b78](https://github.com/uktrade/platform-tools/commit/1206b7872e4534a75d3eaed3d08335d29d9f9465))

## [10.3.0](https://github.com/uktrade/platform-tools/compare/10.2.0...10.3.0) (2024-07-10)


### Features

* Added an 'account' parameter to the environment_pipelines config ([#490](https://github.com/uktrade/platform-tools/issues/490)) ([b0ad4d1](https://github.com/uktrade/platform-tools/commit/b0ad4d19b529aa14abf0861da5e1572364f8164c))


### Bug Fixes

* Dbtp-1094 use platform-helper notify for Slack alert on publish to PyPi ([#494](https://github.com/uktrade/platform-tools/issues/494)) ([dcb3482](https://github.com/uktrade/platform-tools/commit/dcb3482d3b8cf5838bd595e27ebf341f5c04a201))
* DBTP-1148 platform-helper environment generate should exit it not logged in ([#496](https://github.com/uktrade/platform-tools/issues/496)) ([4ae5e7b](https://github.com/uktrade/platform-tools/commit/4ae5e7bb415cf59a35da1d5aed7d9213c38468e3))

## [10.2.0](https://github.com/uktrade/platform-tools/compare/10.1.0...10.2.0) (2024-07-05)


### Features

* DBTP-1116 - Support configuration of the RDS backup retention period ([#491](https://github.com/uktrade/platform-tools/issues/491)) ([a431184](https://github.com/uktrade/platform-tools/commit/a431184fda45183f9ed287d2b9e685b86420d992))

## [10.1.0](https://github.com/uktrade/platform-tools/compare/10.0.0...10.1.0) (2024-07-04)


### Features

* Add defaults to AWS config ([#487](https://github.com/uktrade/platform-tools/issues/487)) ([ae66e93](https://github.com/uktrade/platform-tools/commit/ae66e9347c542cee77d933d9a80e89dbf529b8fe))
* DBTP-1040 - add support for s3 lifecycle policies ([#485](https://github.com/uktrade/platform-tools/issues/485)) ([92c7dc8](https://github.com/uktrade/platform-tools/commit/92c7dc8649f7c3514ce3066e3c04488eaad0619e))

## [10.0.0](https://github.com/uktrade/platform-tools/compare/9.0.1...10.0.0) (2024-07-01)


### ⚠ BREAKING CHANGES

* Update to use terraform-platform-modules 4 ([#482](https://github.com/uktrade/platform-tools/issues/482))

### Features

* Update to use terraform-platform-modules 4 ([#482](https://github.com/uktrade/platform-tools/issues/482)) ([1d91bc5](https://github.com/uktrade/platform-tools/commit/1d91bc5b54322141c1a3ee5db1bacb6b0e5f358b))

## [9.0.1](https://github.com/uktrade/platform-tools/compare/9.0.0...9.0.1) (2024-06-28)


### Bug Fixes

* DBTP-1093 - Add postgres version 16 to conduit image ([#477](https://github.com/uktrade/platform-tools/issues/477)) ([7d8747a](https://github.com/uktrade/platform-tools/commit/7d8747a2e4c39b8417d1c2b7a12d0ca56761d8e0))
* DBTP-1504 - Fix unauthorised error in OpenSearch conduit CLI ([#483](https://github.com/uktrade/platform-tools/issues/483)) ([1248ddd](https://github.com/uktrade/platform-tools/commit/1248dddb942702930aaed8ae055839dd86a076e8))

## [9.0.0](https://github.com/uktrade/platform-tools/compare/8.8.0...9.0.0) (2024-06-21)


### ⚠ BREAKING CHANGES

* Changed platform-helper to use the combined platform-config.yml file rather than individual config files. ([#461](https://github.com/uktrade/platform-tools/issues/461))

### Features

* Changed platform-helper to use the combined platform-config.yml file rather than individual config files. ([#461](https://github.com/uktrade/platform-tools/issues/461)) ([b9bbef2](https://github.com/uktrade/platform-tools/commit/b9bbef2574fa0c4da0d416d6d8d84ba985f97d41))


### Bug Fixes

* **pipeline:** codebase pipelines branch name may be undefined error ([#474](https://github.com/uktrade/platform-tools/issues/474)) ([41de810](https://github.com/uktrade/platform-tools/commit/41de810a21968b4ae3a847ebdce503477238f5c4))

## [8.8.0](https://github.com/uktrade/platform-tools/compare/8.7.0...8.8.0) (2024-06-17)


### Features

* support developers bypassing maintenance pages ([#453](https://github.com/uktrade/platform-tools/issues/453)) ([8cba322](https://github.com/uktrade/platform-tools/commit/8cba3228283ef11ea7361acc1335321996a56fef))

## [8.7.0](https://github.com/uktrade/platform-tools/compare/8.6.0...8.7.0) (2024-06-17)


### Features

* DBTP-612 allow wildcard in branch names ([#457](https://github.com/uktrade/platform-tools/issues/457)) ([9b9aaf2](https://github.com/uktrade/platform-tools/commit/9b9aaf2fa3832ddbb9ec3a972501d0286cdcfba9))


### Bug Fixes

* add dmas-migration to available environment template options ([#468](https://github.com/uktrade/platform-tools/issues/468)) ([6e98ca1](https://github.com/uktrade/platform-tools/commit/6e98ca13bde76612ead0622cd56fee9490dc3e41))


### Documentation

* Fix typo in README ([#464](https://github.com/uktrade/platform-tools/issues/464)) ([3ce139f](https://github.com/uktrade/platform-tools/commit/3ce139f4c643821928c4ac248f366d45de243f39))

## [8.6.0](https://github.com/uktrade/platform-tools/compare/8.5.0...8.6.0) (2024-06-10)


### Features

* Add prometheus-policy extension type ([#456](https://github.com/uktrade/platform-tools/issues/456)) ([e2b37ab](https://github.com/uktrade/platform-tools/commit/e2b37ab251a86d7ef65b276434522589bec078ed))


### Bug Fixes

* DBTP-1053 - Fix opensearch conduit parameter path ([#458](https://github.com/uktrade/platform-tools/issues/458)) ([b7e7b07](https://github.com/uktrade/platform-tools/commit/b7e7b0776f72300384a952a6daae54b95415718a))

## [8.5.0](https://github.com/uktrade/platform-tools/compare/8.4.1...8.5.0) (2024-05-31)


### Features

* Add slack notification commands ([#448](https://github.com/uktrade/platform-tools/issues/448)) ([ddd33fb](https://github.com/uktrade/platform-tools/commit/ddd33fb11bdb932f306c3d0443ad8b3504918146))


### Bug Fixes

* redis and opensearch parameters missing ENDPOINT suffix ([#446](https://github.com/uktrade/platform-tools/issues/446)) ([99f1c3f](https://github.com/uktrade/platform-tools/commit/99f1c3f2a3a396585580e115172ac262a8d4ff61))

## [8.4.1](https://github.com/uktrade/platform-tools/compare/8.4.0...8.4.1) (2024-05-23)


### Bug Fixes

* platform-helper generate ALB bugfixes ([#438](https://github.com/uktrade/platform-tools/issues/438)) ([3ba7471](https://github.com/uktrade/platform-tools/commit/3ba747110ec080d736344d279b3130b6fba08ec4))

## [8.4.0](https://github.com/uktrade/platform-tools/compare/8.3.0...8.4.0) (2024-05-22)


### Features

* Cleaning out pipelines config before regenerating ([#439](https://github.com/uktrade/platform-tools/issues/439)) ([421b8f9](https://github.com/uktrade/platform-tools/commit/421b8f9ceb22ee11d455d580589f08b67276c175))


### Bug Fixes

* DBTP-909 - Remove CloudWatch log resource policy ([#440](https://github.com/uktrade/platform-tools/issues/440)) ([0a3e167](https://github.com/uktrade/platform-tools/commit/0a3e167b79a243eeeb5a81a0bdc5d9d5129fd4c4))
* Update get_s3_kms_alias_arns to check for environment name ([#442](https://github.com/uktrade/platform-tools/issues/442)) ([36e41e6](https://github.com/uktrade/platform-tools/commit/36e41e64293618ce0816a459a6fd7fa408abc3a9))

## [8.3.0](https://github.com/uktrade/platform-tools/compare/8.2.1...8.3.0) (2024-05-20)


### Features

* DBTP-933 Add option to Platform-helper to manage .aws/config file ([#428](https://github.com/uktrade/platform-tools/issues/428)) ([9b8e0a3](https://github.com/uktrade/platform-tools/commit/9b8e0a3356afb3b2deed7b490ce607ca2606341b))
* DBTP-969 Allow HTTPS GitHub clones ([#432](https://github.com/uktrade/platform-tools/issues/432)) ([0b1085d](https://github.com/uktrade/platform-tools/commit/0b1085d92c859493b3a0e3ecc722282245c35e84))
* Validation usability improvements ([#430](https://github.com/uktrade/platform-tools/issues/430)) ([ee80ed0](https://github.com/uktrade/platform-tools/commit/ee80ed04f3048b54d83da99ee35e5364cb07ff25))


### Bug Fixes

* DBTP-989 Make platform-helper generate skip generating AWS Copilot environment pipelines for Terraformed applications ([#431](https://github.com/uktrade/platform-tools/issues/431)) ([04b5092](https://github.com/uktrade/platform-tools/commit/04b509265ed5c4246e3fde15f1898f9c06ca528d))


### Documentation

* Mention releasing non-breaking changes before merging breaking changes ([#437](https://github.com/uktrade/platform-tools/issues/437)) ([bee47b6](https://github.com/uktrade/platform-tools/commit/bee47b6a4851e404faf170feb007a10b75b1bdb7))

## [8.2.1](https://github.com/uktrade/platform-tools/compare/8.2.0...8.2.1) (2024-05-07)


### Bug Fixes

* env generate vpc name not found bug ([#426](https://github.com/uktrade/platform-tools/issues/426)) ([2acf0fc](https://github.com/uktrade/platform-tools/commit/2acf0fcb1e3169dccf91254c83b5089b40860163))

## [8.2.0](https://github.com/uktrade/platform-tools/compare/8.1.0...8.2.0) (2024-05-03)


### Features

* DBTP-860 Add a command to generate/update environment manifest files with VPC/ALB config ([#412](https://github.com/uktrade/platform-tools/issues/412)) ([27f5f1f](https://github.com/uktrade/platform-tools/commit/27f5f1f8a9e5cf7e7a3b9e7ae50ca7b583c273d1))

## [8.1.0](https://github.com/uktrade/platform-tools/compare/8.0.0...8.1.0) (2024-05-02)


### Features

* DBTP-779 - Trigger documentation update on new release ([#417](https://github.com/uktrade/platform-tools/issues/417)) ([22bb105](https://github.com/uktrade/platform-tools/commit/22bb10532e56b073fb13873373ffa80a69fa8988))


### Bug Fixes

* DBTP-953 Unable to set up conduit with admin user ([#423](https://github.com/uktrade/platform-tools/issues/423)) ([1c86195](https://github.com/uktrade/platform-tools/commit/1c86195d359c3f7c3d5b83bb9c586b81d9a6f176))
* update Postgres addon type for Conduit ([#422](https://github.com/uktrade/platform-tools/issues/422)) ([2b43960](https://github.com/uktrade/platform-tools/commit/2b43960ac64d04ec8595916f7f6fe92fd97794d2))
* Use fake file system for create command docs happy path test ([#414](https://github.com/uktrade/platform-tools/issues/414)) ([bcb9878](https://github.com/uktrade/platform-tools/commit/bcb98782fcbcee7b41cf735aaecc7a235875e3dc))

## [8.0.0](https://github.com/uktrade/platform-tools/compare/7.0.0...8.0.0) (2024-04-24)


### ⚠ BREAKING CHANGES

* DBTP-885 Rename addons.yml to extensions.yml ([#413](https://github.com/uktrade/platform-tools/issues/413))
* DBTP-905 Remove unused bootstrap config files ([#406](https://github.com/uktrade/platform-tools/issues/406))
* Update aws-cdk and aws-cdk-packages to fix CVE 5777 ([#409](https://github.com/uktrade/platform-tools/issues/409))
* DBTP-905 Remove bootstrap commands and requirement for bootstrap.yml ([#402](https://github.com/uktrade/platform-tools/issues/402))

### Features

* set the ECS cluster name ([#407](https://github.com/uktrade/platform-tools/issues/407)) ([8f6af32](https://github.com/uktrade/platform-tools/commit/8f6af32532e112a0bd550884acee98bc0ca1f654))


### Bug Fixes

* DBTP-907 Platform helper generate version file ([#403](https://github.com/uktrade/platform-tools/issues/403)) ([f386383](https://github.com/uktrade/platform-tools/commit/f386383fc511757bdf9231f0ffe3a1d8aa971461))
* DPTP-923 Mock function that causes problems in generate tests ([#411](https://github.com/uktrade/platform-tools/issues/411)) ([3eb57bf](https://github.com/uktrade/platform-tools/commit/3eb57bf35301a489bc520aad4b3c2c95ee0fd6d6))
* Update aws-cdk and aws-cdk-packages to fix CVE 5777 ([#409](https://github.com/uktrade/platform-tools/issues/409)) ([ed3fe10](https://github.com/uktrade/platform-tools/commit/ed3fe1063b3851f2b5b568976bc79a5da2f9b5f5))


### Miscellaneous Chores

* DBTP-885 Rename addons.yml to extensions.yml ([#413](https://github.com/uktrade/platform-tools/issues/413)) ([ecdabd7](https://github.com/uktrade/platform-tools/commit/ecdabd7cca94bd7cb4d55c866327734c22f81fb0))
* DBTP-905 Remove bootstrap commands and requirement for bootstrap.yml ([#402](https://github.com/uktrade/platform-tools/issues/402)) ([08019eb](https://github.com/uktrade/platform-tools/commit/08019eba2cf909e4ea3bae008f13ca8ee8dd3d72))
* DBTP-905 Remove unused bootstrap config files ([#406](https://github.com/uktrade/platform-tools/issues/406)) ([70e9aec](https://github.com/uktrade/platform-tools/commit/70e9aecc836094e07fc234faf9cbc7606b76ff37))

## [7.0.0](https://github.com/uktrade/platform-tools/compare/6.2.1...7.0.0) (2024-04-15)


### ⚠ BREAKING CHANGES

* DBTP-859 Modify make-addons to support Terraform stack ([#391](https://github.com/uktrade/platform-tools/issues/391))

### Features

* DBTP-777 - Automate release version ([#395](https://github.com/uktrade/platform-tools/issues/395)) ([ce28788](https://github.com/uktrade/platform-tools/commit/ce287883bde04fab01062fb330ec76229fb2ff2a))
* DBTP-859 Modify make-addons to support Terraform stack ([#391](https://github.com/uktrade/platform-tools/issues/391)) ([b3eb9db](https://github.com/uktrade/platform-tools/commit/b3eb9db2976fe337b690649b66e939336d1ccc6c))
