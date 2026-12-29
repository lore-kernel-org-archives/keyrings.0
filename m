Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515699;
	b=UOxRf38+7xYzxpQkilK/SLRsJpWlBH6DuZHC0qhz1f+lnu2Dzx0qFkaoWQTgtreyB/Vq
	 g6ENXupHkReIGHnoVqme3nn5Uv8BKD3QwBUPJI3URW3KQGSuA8MDeOp599p95xrmticB5
	 R816ldiGLXnAm9PjbZ6zSC6007gTaB+01sZYscHyUEg9rc0owMawd2JpJig5j1PNv2jsZ
	 u5u/vvoJW1kQceJmOe/5E4g7/Y6OO4UbgdG5wOi7U9jTjeWZpa70RNK550tDu9/uE3KFs
	 id7wEAwRfklJZqxpIX7stukByLK2GgoR3JJt5/JLcyzpeV3HFMxIufqoW+yK//9+wmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515699;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Mbe5b0synZGeGd7ZHZtA2KUd54yoHD07ZQZzaD5oKHI=;
	b=eoJOuz9VEr9jZLR/HRlltNBDb624W8qn35upxG+2kNGxIx9KMiNLLPcxkCZqmpY4Wrly
	 6MpASiXM4qYUs2nC2KjFr9jttJU3R5NM96rRvicibgguPS5qqALl0OXkf9zHkiYuLUwaj
	 SvJCoZKvaEavtV2gugiHLUKSugUw7vQksqewxbLZi5aAbqu5K05F5O9rjM9xe2dHYhGn0
	 l7xMism3Kvsffim1I1WIMiPXFlAeQpstKixWVRwLyofdVoCF5q96yxm7qhEyzTiMPRN3y
	 6D4Zb08HI8PqpdziLEgeyccVpV5DpG7Cyu39HCtgWNKfESUmcwnhAZ72vyubF7qoIPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Qj5pgFKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.24
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011024.outbound.protection.outlook.com [52.103.72.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB06D606A31F;
	Tue, 29 Dec 2026 03:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB06D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Qj5pgFKO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eBhqvKtbrySaJgi8mrjK9Tcb6282o39Zqf4K+pzMOvANA80lqx/lNzrZJ5LcT1JCqvGqWi3Nii5ssx9xoWLh6uQKCmzUD5MyTjFGh/Ti+6pldv3aRRN4kFJXeKKc3NNbvWil0eVBnzD6yEDXvoN5PjIYDbvUv5Y2Fc+S4yyRxZjwVqzTJWn1pAouIXzbgCU6NVbDrFXm7+nMzOQ+56CWXUlJYIfKelafCPmPt8o6OXHDDW+/S2qqfnGDOzo4eSPio6cJAjpR1FVcqYoVkzxH31dWQb6GBdOWkUhVlxhaPlHkIHn7AOFbUEh+mMrgPYp1yukEXZlUZMA1HdQsNwO/oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mbe5b0synZGeGd7ZHZtA2KUd54yoHD07ZQZzaD5oKHI=;
 b=GwMAn/Jv2rgu1TozNEG8CcN9Z5yTe0z/XgxxYxA9M71j0vdkY3ObvpZTY7SAENFW4cD9bWcC5CDMAiVMtRhaONJtEsxkSmISUgb8DQ65vHlWTGjv8ejZ1BjpWI1jCTP5a5xOCiOgz79A1VqoMd3xHN9DisP3F9AWs+VQ+Cf0P8uO1SldnRzPYJ7Aryg8Z4bVZqKfzpytklOy9KdSbVrwtuXl5aanu3iGDx0HLkAOFizEU4EA8+1KQCQtCjolrPC7VK06GPls1aHhBB+fwW46tcF2MfUPg2lcG7Kem9ZdNgGtFN9+nwA+98+1xIFvWjQuhSqwwpoW7NbYYUlLAxYe+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mbe5b0synZGeGd7ZHZtA2KUd54yoHD07ZQZzaD5oKHI=;
 b=Qj5pgFKOKv+fy8w0SSV2Y/aReo2XnESu2+3JN54JuJoKkA47ZGZeatzOSbSgCPVv2U1XuTszUcr8baeGPDEJICoGo5VLsTSa2L0OqH37dB9pc+ZI6qdebjVhnzDRs+a8Y4hIsNfMufPukzV8t+dzGPlEla3FH260S4fgt16UzdzEdwslsVi1bdFqWt3qEjhyUej8HmGBVr4PJBnLGcIXf8eVl4VPX65FxybJnXc/slpCx2/Lq1THWe5BKP1kuWNAC1sryoD6IOF7n/GYFJ/O/C5R0h8kqjiMHkodqRoaKCJbDk+a9w3/VqMT2ugYrYNx4rSqLJLyqPil0zvsp18ifg==
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22c::12)
 by MEZP300MB640354.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:301::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 03:41:33 +0000
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c]) by ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:41:33 +0000
From: Mingyu Liu <Edwardliu0214@outlook.com>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Mingyu Liu <Edwardliu0214@outlook.com>,
	keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guicai Ma <maguicai@kylinos.cn>
Subject: [PATCH v4 0/2] keys: Enforce keep guard when moving keys
Date: Mon, 28 Dec 2026 22:41:05 -0500
Message-ID:
 <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::25) To ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:22c::12)
X-Microsoft-Original-Message-ID:
 <20261229034113.51489-1-Edwardliu0214@outlook.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ME0P300MB0618:EE_|MEZP300MB640354:EE_
X-MS-Office365-Filtering-Correlation-Id: 74bac558-631c-4e3d-6d30-08df655da188
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|41001999006|51005399006|19110799012|23021999003|25010399006|260925184616899003|24021099003|15080799012|5062599005|12121999013|5072599009|261223233016899003|1602099012|40105399003|3412199025|4302099013|440099028|10035399007|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?oXzsrCOPrlYEjosa/doVJNeHk/vd2//cvM2lwuv4AHNovDyFNaK175bXRAxu?=
 =?us-ascii?Q?F30rSBS04XA1h1hdZKHwfXAvJO21KO2z5Q7sX2JOyfe9AKrj24Dyp6LKnGxT?=
 =?us-ascii?Q?sbjEnmsnRlc1ApmRn0OanhPJZCjHcieXeWu6NNvlVC4BQkMqf29GDMvlLqrA?=
 =?us-ascii?Q?m53vjcJd/yrZwAkqLg9QIPXiVhzWyuhdFPBAT5gUDGBDs3sPawPN4idP8U9z?=
 =?us-ascii?Q?9han2j60avk8PAwNmiGgDUUD3QeJtLpNcEUkxYA12muAh8Svc/Law1KBz6dZ?=
 =?us-ascii?Q?xbvAFa5HtIUm5RDg//2WOtOhLBLgVZXezMgDHig8zdfA775zLSTqgA07NVjQ?=
 =?us-ascii?Q?Fr1BUYCsjnZ7lI95NueILyzGUGC2sxQvTOcfU6B6f9k4z3aPDo/W9BF0ZIGL?=
 =?us-ascii?Q?22XirVxQGAbMqAy/J+Qx83E6U1RHhB4WCCCeYG0da7PGHgNjVcgScNEepqbJ?=
 =?us-ascii?Q?1BsThey8Immg1eZHyJJlOJRtragwQngAStKQhO8QfOVScyfJD+hBK/Fn028B?=
 =?us-ascii?Q?VCUJHHTYIRhYrAlSnzuVueTspBlXVix/H/BNmVSXCxqRY1ih3kh9vdeq2CXZ?=
 =?us-ascii?Q?Ii6HtlKE3Smg6NlP8ocXox30yPzYZcJIiClYcCieODFc7p4hsPP+R12wDItx?=
 =?us-ascii?Q?1Kz0HPQwgdVv57kZ0dsUcVFAWYBh7n45pbF6VvBUltjq6NuXeXiu+A4BXCrV?=
 =?us-ascii?Q?0z0PSIn/OU8zXk/qgfbfDrnEPHKdPgACbMwCSLnjTrK3w/5e5cgCtHdV7Xrh?=
 =?us-ascii?Q?KFTogeILzRFDl6um0xjzu61+jplkwhe9JsnKckFLMhqYge5DxqbBjCeTPzJT?=
 =?us-ascii?Q?9AyqNoiOwEyYOeGW3Nmzs0beYzJTnCgI/KZQIf5noJjP2ZRRPnQARiVUHG7B?=
 =?us-ascii?Q?GLzTpZpJqqmsL/UCT00qESVUc5mGWAZ7xcrdGL7E8uD9D9teugyNNuA10Pj7?=
 =?us-ascii?Q?rcOkG2aiI/ZEOnmC2fjNRQk2Vaf2CmYCTvsXPk+rLges2QcomaQlbO+OVQpj?=
 =?us-ascii?Q?ETXV5opuUxYyspKzniFAtMw20JBWBv+MOy+k/1Opbm8OC1hDp/MOY7ayFPQ0?=
 =?us-ascii?Q?s1GEnkIKbqCm6jwP4xP+Ap7ykzMHTbdxSAVU5qX0EJvflV7zPhc=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yv8QDAcIun9nJ0y4p4ZVEfs/I6qXaP23dcYGtUsRubibTaE+4Fpsm/OTLm4V?=
 =?us-ascii?Q?iTz7oZ5gtaPzyHj47ldp8BIcYYYkadpw4rKDccgeB19IAmhqFJFNSmWsV4zP?=
 =?us-ascii?Q?XdwoY/WlqTqcBwwhhOvorpzue+2jBfAlTHBB8rrF29R4QXvCHcHXOQEhxw+7?=
 =?us-ascii?Q?LXRuS9gG7NTRa2vgFVOkQsWOg0btVxQsiBqOW3XYelBSFRuKl2E/QYGyxY+g?=
 =?us-ascii?Q?ABtng4MhGq/vXQ8rOWD8taP+sgE91O7L8ld+6iPQN6RO9AkpF98rYt/syRIi?=
 =?us-ascii?Q?sLuD/+uT8xyUS0dAv5yNUkEIpILYzIRUYe4p1IICoKkFjiiNmsa9RpRyFQ9O?=
 =?us-ascii?Q?B/aVoalqh+bqA234Ba4iYqmuQJ3lH101dBw1iiNmq4ed9L6WWDQK9FQlIzcZ?=
 =?us-ascii?Q?5+1qhjHndYuVq0sAh4yYNL76JQBiVIe+kSJR0fRC3NEwuhoMiCJwz2sBBqgx?=
 =?us-ascii?Q?6qf0caHpE1BwCNnb/6uagTRGaqkSCIjJ1vJM11CeSjCXW4bx/8sGFOlHRAdW?=
 =?us-ascii?Q?rTMIqTPvyVylR4lqiRpTpdTO4WsYSGD2MbmWdWN8who1OmDgcBY9vsn8e1PC?=
 =?us-ascii?Q?PkjuS3O9z5OZ+r+vF0hq0oTlxMQIpn3xUVq+4oIA8UrsPB5YG4CVep/J7ypB?=
 =?us-ascii?Q?OScmCYmVLl0ISOI/4+PWsEs1qjqQ5Ku88k1Y+Sebo/MAj/Q5MM7hJJ2DgUXr?=
 =?us-ascii?Q?OIwYA5SWdXUlVUKulsOmTDoLWYDOrtZId8qP7sFtK+gidYECnOnm1qzivI1b?=
 =?us-ascii?Q?wr7CgHENNDVne/TF44AgYwCgNaOyTjiOM8KL0p0xg0nBZ56hVN2Nr/xJhuPO?=
 =?us-ascii?Q?Cku2i+E4+qTEBWE6ePXkRyxkXUWFzlhdOxMT3/lGIvC1z2M+FNa6DMAciHq6?=
 =?us-ascii?Q?fcl2jAYyGwO9FVXNzCKKdtYsckBo/SHXIhTdsFP1IhFXDhHTtFdFpQHbsykn?=
 =?us-ascii?Q?eI41iUOjiI55DSp2CG+EHRycLLfjtsip6ciG14wgzlrni7AIhoC2JjUDMN7/?=
 =?us-ascii?Q?rrBlxHYwldlIbaA7Yd/6aM6q9IC4duFUPE6zyjHw+aO9WrosfMAJyCH6daSK?=
 =?us-ascii?Q?tKIL7p8Nm/uqWU4YDdsAKdrdzjnyZnrg1RDabQ6Z/IWpcW23ySWkoLn8ulOo?=
 =?us-ascii?Q?r7gajXOKXyigZnqp74hktWIg2+ocVyDV7+NRjhO9zLo+7Qo5xAOgsaLKOh6n?=
 =?us-ascii?Q?2s162ILCcLsPqX0yzDYxepazQfF3EmEMkZI5xn96Qt6s9MGDpyokdagl10gp?=
 =?us-ascii?Q?C2ipw/Ke6EaoQrF6ADpOY+u9kyLni5lYuVmTQLvpVs2jGPogU3U1PWpXuJOG?=
 =?us-ascii?Q?vSwnYMC7TgvmX/Aarg6QXo0n1mfc99NRXaKO36DcFWGgtjT4m5IWCkcosvO+?=
 =?us-ascii?Q?KTY2oSnHMJqw/W7IZ6z+vJ88Q19P4jeqq9OTZZSrnqz6cZTSMQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74bac558-631c-4e3d-6d30-08df655da188
X-MS-Exchange-CrossTenant-AuthSource: ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 03:41:32.9881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MEZP300MB640354

KEYCTL_MOVE can take a KEY_FLAG_KEEP-protected key out of a
KEY_FLAG_KEEP-protected keyring, although KEYCTL_UNLINK refuses to
remove it.

Patch 1 enforces the same restriction in key_move() and documents the
new -EPERM return path. Patch 2 adds KUnit coverage for the normal move,
protected rejection and same-keyring no-op paths, and for moves where
only the key or only the source keyring is protected.

The five KUnit tests pass on UML with this series applied. Without
patch 1, keyring_move_keep_key_fails fails because the move succeeds.
With the tests built as a module on x86_64, a W=1 build has no warnings
from security/keys.

The race fixed in v4 was checked with a throwaway test that is not part
of this series. It sets KEY_FLAG_KEEP on the key while key_move() waits
for from_keyring->sem. The move succeeds with the v3 check and returns
-EPERM with this one.

An AI assistant (Claude) helped with v3 and v4. For v3 it reworded the
changelog of patch 1, rebased the series, wrote the cover letter and ran
the tests. For v4 it moved the check in patch 1, wrote the two new tests
in patch 2, updated both changelogs, wrote this cover letter and ran the
builds and tests above.

Changes in v4:
- Check KEY_FLAG_KEEP after __key_move_lock() instead of before it, to
  close a race with __key_instantiate_and_link(). Reported by
  sashiko-bot, with the fix suggested by Guicai Ma. This also means that
  a non-keyring argument gets -ENOTDIR first.
- Keep the check in key_move() rather than in keyctl.c, where it would
  run without the semaphore. keyctl_keyring_move() is the only in-tree
  caller of key_move().
- Add tests for an unprotected key in a protected keyring and for a
  protected key in an unprotected keyring, as suggested by Guicai Ma.
- Add the missing MODULE_DESCRIPTION(), reported by sashiko-bot and the
  kernel test robot.
- Rebase on current mainline.

Changes in v3:
- Reword the changelog of patch 1 to say that the check is missing in
  key_move(), as suggested by Jarkko.
- Name keyctl_keyring_unlink() in the changelog, since that is where the
  existing check is, not in key_unlink().
- Rebase on current mainline. Only the key_move() comment had to change.
  That comment hunk needs a small fixup for backports to 7.4 and older.

Changes in v2:
- Split KUnit coverage into a separate patch as requested by Jarkko.
- Keep the fix patch limited to code and documentation for backporting.
- Add a stable Cc trailer to the fix patch.

v3: https://lore.kernel.org/r/ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM

Mingyu Liu (2):
  keys: Enforce keep guard when moving keys
  keys: Add KUnit coverage for KEYCTL_MOVE keep guard

 Documentation/security/keys/core.rst |   1 +
 security/keys/Kconfig                |  13 +++
 security/keys/Makefile               |   1 +
 security/keys/keyctl.c               |   2 +
 security/keys/keyring.c              |  15 ++-
 security/keys/keyring_test.c         | 167 +++++++++++++++++++++++++++
 6 files changed, 195 insertions(+), 4 deletions(-)
 create mode 100644 security/keys/keyring_test.c


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0

