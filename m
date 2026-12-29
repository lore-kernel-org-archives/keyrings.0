Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515721;
	b=uzkMs0m69ru2CILxcD/cSwNT2+Wge9AF7hQKIcB+XhB17gduNlNosLg02HKqNV3L/K60
	 ZfN5T1puypIzE0fwQib0iqEwmge/JOg/Am6tt071BxihwtGzthV+IU6wZAV8RsaLLLZ3Z
	 3bE8o2dYbVt5q8PY4cfrnI5xD1ZStzAnHlHjS4AKvJwevPRUMMu48CLjuMoiyekkhfsZ1
	 ITAlqAKdK1xkfZMg0MbN/lb1dsymxbSQh9DmrAV8RoRNlKlCCCzLsYlCbD4+8L4oVuYo0
	 HsUo7P+JcfOp0oBKuHRWooQRvzoddkXNJz/GimBGZimU8QVzeHhiehAWEEcNY6eAs7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515721;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=o9Sp0Gh7jlfbeFGyPYCuvjcqwW9D+ySOcaC87yZyGLs=;
	b=gxt3+RobkMJARkc7kP/FiWlVix9vfDa9XewnvJZG4GY+H0KcG7Zzhtrz+fqnIfIWX1U2
	 Vp1bnOflXpMsvI1lMoYhahigfX2TDDSS5KQgYUgzUX+VD7HoJxnKHyiTfs2IVaSXYwDFm
	 RDxZaQTMoBWS7U4qiM1fcwyFiU4Z9K9XoL2FyEiXwu2PpMnH/Qg8IUy39fxlM5Go2my01
	 Pi7SluKe+ZWV2SuFMwB1KyEAy5mwqomEtJZiG7p0NHhpUKBE6oPbZRFyffimfxQmQzjUO
	 Vg/4hUD0ewRbijbnvbJDKHWHUfgZjb/5oseXc6DuLWyC8fhcO8kIoCB4i3KNZQYyOLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Arv8jB6N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.30
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011030.outbound.protection.outlook.com [52.103.72.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D590606A31F;
	Tue, 29 Dec 2026 03:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D590606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Arv8jB6N
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FnFnXB4G1Ji7ia+dSb8cxHTYIz2Kab4XUiSC3maWtZ5cHAevaIhEVFTyPLi92tWiDeH4UD0s0vMJSr7Z910igmXKFAeIfMMdjrgy98Ex0KBGe5qVQmYefjc3jzPFJT3vhHe2hr7CAQAvE1W4V/Mh2t/upPWQQtjyyxjK9N/zRlHT3ug2oU8q0Ncl3Ytn0IHS6zJwnDQcQbXaSXQ+hi9hdVhPSIG0NoBGiRU1JKFXcuRBF5CLMpjyiqr4w9v8BdH8yf8hOCfpjGE0nAj32feakEJqwLEOyyYZQKjxbCRy4e+jDGd4/4VSK3SDI12dW9SMGRFpA8tjR37vI6zDUDvZCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o9Sp0Gh7jlfbeFGyPYCuvjcqwW9D+ySOcaC87yZyGLs=;
 b=Tiwod6N7U4gwVCRP7kCz5BP+FC0kKVsQGlvvIN6o7zW65hmSsDgJbxmU59nupOd/uoq/ULUkqY5Rwpwtn4QBNr9Y3twKxOy+7N8Whcr/U9gtu0UrmWkyCt65bTmR0O9tol1CKTEi6tL/9Xbcn0SqfoWanlJXowqa/xDoAAURYr3Ds36DUO6/PSDzv6Eh/+kbfQ3ly1xcLC/pFOD6rHGWdq5a+3lK4EtuLRkEAGLSEMnvbyz/idCF9Pz4rgV2TPUzK/D5zLZYOV3z5fJZRf29S0GtGYv0swJzb1o4IzOvqcWo+ndaOPgBPtxGuvTFMLQ0XVKUdtjPNhJtAcW57EXm3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o9Sp0Gh7jlfbeFGyPYCuvjcqwW9D+ySOcaC87yZyGLs=;
 b=Arv8jB6N9eEEhlwNuSMmz5pTF/6J7Cg+YT0XNUzb/jy+b26DVNfv0RAZEwJipErCupwgWh1ahxTpuCe0ULE2Mu3PGQuRJr+ZWir7FH3/nAMQIvpGC8PMY5w2NP9mrqZic5sZBLnrE0yrmRZFgRehmrjm01jXnaiWNwR+ch0DLF2w1PbGHOdhhDNzapgweHuPJ2fHxg77BdwpuDlfYiVhw6fiANEz3B4C2CxdXY58TdzU+wRLqaNgiuCXvqQ/J5ZlWITggxbOLT7wtw3cPzMgUa9t9HhH9JShL2mjjUTNabI5K3gPVG9mV7yiXw9X/Pl6tzAYqiFUg0Y6HgXZm4XU2A==
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22c::12)
 by MEZP300MB640354.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:301::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 03:41:56 +0000
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c]) by ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:41:56 +0000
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
Subject: [PATCH v4 2/2] keys: Add KUnit coverage for KEYCTL_MOVE keep guard
Date: Mon, 28 Dec 2026 22:41:07 -0500
Message-ID:
 <ME0P300MB06182735DBDF8B2BE3FBD4A3AA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::25) To ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:22c::12)
X-Microsoft-Original-Message-ID:
 <20261229034113.51489-3-Edwardliu0214@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9ba168a4-f156-4fd0-8726-08df655daf59
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|41001999006|51005399006|19110799012|23021999003|25010399006|260925184616899003|24021099003|15080799012|12121999013|5072599009|261223233016899003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?xoU7vb0VRh7KmVypg/w7uDhY/cgiiSoqr0t3JmvAQZiJMGINNxOVcyazPvUW?=
 =?us-ascii?Q?Xzh/G2ZXUM1K+ZjdymhAtRTOScz36LRMplQMRWliJbJRHyzZtIFmp3od+2se?=
 =?us-ascii?Q?pzBmxkfQmXrztfBMpsTvJ09cCwuD6Lr5uq4nlhMLFDZPDIdWfDKuii32oECn?=
 =?us-ascii?Q?sEfnDciHdDSo4bOn2V618m8tGlLW7UobgofiPExD+XZ2awJ5rPIss5aG/LSc?=
 =?us-ascii?Q?Z7CzImo0fvCAyyGhbXtRcIkqqvEkzUxsv4P/ipGtWZHv6oE7qcjsEOUFxUhF?=
 =?us-ascii?Q?/A0PpD9WvdgO04TI5bt7CRQy6qhDWvquLxUJ8IgIqKgjVhlLGYfjGXQ3uohG?=
 =?us-ascii?Q?1E23DPAkU8ECzUtA6NcsdrSrGD7kB69F3rrbaOhr8MText1m4LxKq4QDI6iY?=
 =?us-ascii?Q?URMND7LoXciEH9S1B7OTq9gXxVmJyZRrNGfkunScmkN1OHbbUBL79gmenWEk?=
 =?us-ascii?Q?AZy3Rred5iIKgEoEtPFKvXdlYCAG8wZBEV2lpFoBG42bWGPmvZh9VKJlLcPM?=
 =?us-ascii?Q?dGgPTZj6WCj5vBQ67h2nj38AY2c4XKrOZC6ofJ7TYYUMJ10etT8U6H68YvEC?=
 =?us-ascii?Q?LOMJt/Nm22rwbrWJUdN6wsja0X7t6BGutIcHgI4AQzR8gztj1TPZvuxC4UyN?=
 =?us-ascii?Q?FK8OjRnVNdkTYM3NPJ/tEvRnx25424Ve0j8BPEy4WsKy9RTQg5bNwqZxz+f7?=
 =?us-ascii?Q?z/PY1apFQ1SkYjC5kVxFa1V0WnP7jboIYCeX+xGQ5z2vUi57y4exG002MDZU?=
 =?us-ascii?Q?knsw5ChmDB7uFdHQhuDePam5vXkwTjTs3I2GHHq0VQrnC2X86M26jL9CJuNF?=
 =?us-ascii?Q?RWTDACW7KkhjisElU5FnAxp1r/OwbNqo26VrelknWpcECh+XIcGID9/nm5cn?=
 =?us-ascii?Q?cDR3oaDDuN6WM5pBkzxeTDYm7s6WH1fVaSI5sqeMiP2+Ma9MHSf6G1j+k6E8?=
 =?us-ascii?Q?Ol4QABLRzCEq5r+3GeA1kONoU/+ZJusSSFRpWEyizpXS/0RihGRW8vv12rD/?=
 =?us-ascii?Q?AqnEoXIoWLNhUZKTIxdlPHH99w=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XPGejeGRdqbPGNHiFuPWU8MXrJwTeTU3ye9vZ0Wvp1PMEiqOKp2ga5D0slWm?=
 =?us-ascii?Q?rXpQZa8hOAOBsNGEfaLDi+ri6j1eW3uu8fFKbWKCa8p+yUCMIi40kNVU/moK?=
 =?us-ascii?Q?3p1Bsr1sxO3cQXY5wcYyh3BImfRDh8BOgNfDya3yzwh/YkylmMQlUZ5GauBZ?=
 =?us-ascii?Q?MpcG0xSHnJJ/mg+wLIWuxQr9TwnwgoWyTeH4H5/Ek+S2u9kDyH71S322Sflf?=
 =?us-ascii?Q?o+beYQ2alpEyKRIQstSwRrSSN8Dd0+IuTTDrovgLsTlPPradKtyUB70nS7av?=
 =?us-ascii?Q?8H/1rJSDIMIUyfiGCRzDU3kAsKH8VbmkujJnDeF2nDzIPrxao8trpMmsVrS4?=
 =?us-ascii?Q?IGQhkq8g5mXF8T+y3cqGv4uxtJH3BH5vSYSKKGnA9r7UHpVLkAvQm1+JhaTn?=
 =?us-ascii?Q?ZB4DW7TDd5vLw+8RCQBmlbA9hEb5zQkyU8NLwUON0d0gaTjvcGTa4iF2DSaw?=
 =?us-ascii?Q?l6W9Cwus9Oz5wkK1d+xd7eQamBltdkgWgyPraylEHqX2bEmGs7OHs9GfY7kp?=
 =?us-ascii?Q?txs3y1UZbCxLvBrb/PaDKNsGtOY/CFjCKGtywih76lH4g068lVTZXa6TT8+1?=
 =?us-ascii?Q?GN7jjS/S9K3oKCi0tep31E0euZu16H/aZX4RzxvCibLLRlEvoAMEc1rvZJVO?=
 =?us-ascii?Q?n2IOq52YWFIdPXLtx+1tJu8WbHTsw55jCqNyoKJKu/ZUomepVER99+iE6cqC?=
 =?us-ascii?Q?ojYD53tQH4F7M9eQ0GV4wxaiZvO+4I1xLe7xA4Z0o9u1S5R4ar/b6cVVfGeH?=
 =?us-ascii?Q?DTneoBMlOyesgPta1kY5MperQFV+1HintsiL/I4YpuxTlkanKTDmQGGt/m3W?=
 =?us-ascii?Q?H4suLfwyxRxuM0WmnzFBdZBzCJWwvQxrV5U3TZ1vQJ16esnHTWs2dA3idQv5?=
 =?us-ascii?Q?V/5gHGL6WGdZFo76jnSkOd3DvWdDupPxsTgMEVAaROQvXCQAF7YpwmFhqZpX?=
 =?us-ascii?Q?UjkyV0UNiJv92G/7CeGq1Fw9foRW022xiIPdjyKPT/zXYWAtR7msKyt+QpVQ?=
 =?us-ascii?Q?DYc251Ko6lXLqYsjdsLrR2M0zpuA9TCk1J+Vk1ICW6yxiB9L4gUXmovIbYUa?=
 =?us-ascii?Q?/745S/tFLBtlTxTUJT1dZR6AWA4J+z5yJ2B09eUN0GlgyE8QTf9VKMes6ubc?=
 =?us-ascii?Q?WAwPdojw/TT/QD4f1zxCIDBLoSjxv/+NOt9qaDlvOYmkPt3jHRsStsATn0ry?=
 =?us-ascii?Q?jskwR1PluQ46lbluXTUZ9iXJ4XEI4M1F2bv5diQ9uXAlAJ+TqlHMwxZ46oiY?=
 =?us-ascii?Q?hx11rfKb3qC1tA1NkiEI0Bd8euHDveUFiw9rkvQ6Dm+GVpc3DqW8sCud8Juk?=
 =?us-ascii?Q?OetPayXsWNF49b0bVlG3r+pqJpsvbOZdMf/ce+imLz7ETOAoVhkKQ2ibR2Sx?=
 =?us-ascii?Q?Ww+t1C3GeWf0zpv9smM++kxXLgnOoEavoFc7iP4oG9AleTHEZg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ba168a4-f156-4fd0-8726-08df655daf59
X-MS-Exchange-CrossTenant-AuthSource: ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 03:41:56.1649
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MEZP300MB640354

Add keyring KUnit tests that exercise successful key_move(), rejection
of moving a protected key out of a protected source keyring, and the
same-keyring no-op path. Also check that a move is still allowed when
only the key or only the source keyring is protected.

Keep the test-only infrastructure separate from the KEYCTL_MOVE fix so
the fix can be backported without pulling in the KUnit module.

Signed-off-by: Mingyu Liu <Edwardliu0214@outlook.com>
---
 security/keys/Kconfig        |  13 +++
 security/keys/Makefile       |   1 +
 security/keys/keyring_test.c | 167 +++++++++++++++++++++++++++++++++++
 3 files changed, 181 insertions(+)
 create mode 100644 security/keys/keyring_test.c

diff --git a/security/keys/Kconfig b/security/keys/Kconfig
index 3f64d60d0..f5b960c69 100644
--- a/security/keys/Kconfig
+++ b/security/keys/Kconfig
@@ -127,4 +127,17 @@ config KEY_NOTIFICATIONS
 	  This makes use of pipes to handle the notification buffer and
 	  provides KEYCTL_WATCH_KEY to enable/disable watches.
 
+config KEYS_KUNIT_TEST
+	tristate "KUnit tests for keyrings" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Build KUnit tests for keyring operations.
+	  These tests exercise keyring link and move behavior, including
+	  protection of KEY_FLAG_KEEP entries.
+	  They are intended for KUnit runs on developer kernels and are not
+	  needed for normal systems.
+
+	  If you are unsure how to answer this question, answer N.
+
 endif # KEYS
diff --git a/security/keys/Makefile b/security/keys/Makefile
index 5f40807f0..fa583a4ea 100644
--- a/security/keys/Makefile
+++ b/security/keys/Makefile
@@ -23,6 +23,7 @@ obj-$(CONFIG_SYSCTL) += sysctl.o
 obj-$(CONFIG_PERSISTENT_KEYRINGS) += persistent.o
 obj-$(CONFIG_KEY_DH_OPERATIONS) += dh.o
 obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) += keyctl_pkey.o
+obj-$(CONFIG_KEYS_KUNIT_TEST) += keyring_test.o
 
 #
 # Key types
diff --git a/security/keys/keyring_test.c b/security/keys/keyring_test.c
new file mode 100644
index 000000000..308a6c2d1
--- /dev/null
+++ b/security/keys/keyring_test.c
@@ -0,0 +1,167 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit tests for keyring operations.
+ */
+
+#include <keys/user-type.h>
+#include <kunit/test.h>
+#include <linux/cred.h>
+#include <linux/err.h>
+#include <linux/key.h>
+#include <linux/key-type.h>
+#include <linux/keyctl.h>
+#include <linux/module.h>
+#include <linux/uidgid.h>
+
+static void keyring_test_key_put(void *data)
+{
+	key_put(data);
+}
+
+static struct key *test_keyring_alloc(struct kunit *test, const char *desc,
+				      unsigned long flags)
+{
+	struct key *keyring;
+
+	keyring = keyring_alloc(desc, GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
+				current_cred(), KEY_POS_ALL | KEY_USR_ALL,
+				KEY_ALLOC_NOT_IN_QUOTA | flags, NULL, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, keyring);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test,
+							keyring_test_key_put,
+							keyring), 0);
+
+	return keyring;
+}
+
+static struct key *test_user_key_alloc(struct kunit *test, const char *desc,
+				       struct key *keyring,
+				       unsigned long flags)
+{
+	static const char payload[] = "payload";
+	struct key *key;
+	int ret;
+
+	key = key_alloc(&key_type_user, desc, GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
+			current_cred(), KEY_POS_ALL | KEY_USR_ALL,
+			KEY_ALLOC_NOT_IN_QUOTA | flags, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, key);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test,
+							keyring_test_key_put,
+							key), 0);
+
+	ret = key_instantiate_and_link(key, payload, sizeof(payload),
+				       keyring, NULL);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return key;
+}
+
+static void keyring_move_user_key(struct kunit *test)
+{
+	struct key *from, *to, *key;
+	int ret;
+
+	from = test_keyring_alloc(test, "move-from", 0);
+	to = test_keyring_alloc(test, "move-to", 0);
+	key = test_user_key_alloc(test, "move-key", from, 0);
+
+	ret = key_move(key, from, to, 0);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	ret = key_move(key, to, from, 0);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+}
+
+static void keyring_move_keep_key_fails(struct kunit *test)
+{
+	struct key *from, *to, *key;
+	int ret;
+
+	from = test_keyring_alloc(test, "keep-from", KEY_ALLOC_SET_KEEP);
+	to = test_keyring_alloc(test, "keep-to", 0);
+	key = test_user_key_alloc(test, "keep-key", from, 0);
+
+	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &from->flags));
+	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &key->flags));
+
+	ret = key_move(key, from, to, 0);
+	KUNIT_EXPECT_EQ(test, ret, -EPERM);
+
+	ret = key_move(key, to, from, 0);
+	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
+}
+
+static void keyring_move_unprotected_key(struct kunit *test)
+{
+	struct key *from, *to, *key;
+	int ret;
+
+	from = test_keyring_alloc(test, "keep-ring-from", KEY_ALLOC_SET_KEEP);
+	to = test_keyring_alloc(test, "keep-ring-to", 0);
+
+	/* Instantiating into a protected keyring would protect the key too. */
+	key = test_user_key_alloc(test, "keep-ring-key", NULL, 0);
+	ret = key_link(from, key);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &from->flags));
+	KUNIT_ASSERT_FALSE(test, test_bit(KEY_FLAG_KEEP, &key->flags));
+
+	ret = key_move(key, from, to, 0);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	ret = key_move(key, from, to, 0);
+	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
+}
+
+static void keyring_move_from_unprotected_keyring(struct kunit *test)
+{
+	struct key *from, *to, *key;
+	int ret;
+
+	from = test_keyring_alloc(test, "keep-key-from", 0);
+	to = test_keyring_alloc(test, "keep-key-to", 0);
+	key = test_user_key_alloc(test, "keep-key-key", from,
+				  KEY_ALLOC_SET_KEEP);
+
+	KUNIT_ASSERT_FALSE(test, test_bit(KEY_FLAG_KEEP, &from->flags));
+	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &key->flags));
+
+	ret = key_move(key, from, to, 0);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	ret = key_move(key, from, to, 0);
+	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
+}
+
+static void keyring_move_keep_same_keyring(struct kunit *test)
+{
+	struct key *keyring, *key;
+	int ret;
+
+	keyring = test_keyring_alloc(test, "keep-same", KEY_ALLOC_SET_KEEP);
+	key = test_user_key_alloc(test, "keep-same-key", keyring, 0);
+
+	ret = key_move(key, keyring, keyring, 0);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+}
+
+static struct kunit_case keyring_test_cases[] = {
+	KUNIT_CASE(keyring_move_user_key),
+	KUNIT_CASE(keyring_move_keep_key_fails),
+	KUNIT_CASE(keyring_move_unprotected_key),
+	KUNIT_CASE(keyring_move_from_unprotected_keyring),
+	KUNIT_CASE(keyring_move_keep_same_keyring),
+	{}
+};
+
+static struct kunit_suite keyring_test_suite = {
+	.name = "keyring",
+	.test_cases = keyring_test_cases,
+};
+
+kunit_test_suite(keyring_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for keyring operations");
+MODULE_LICENSE("GPL");
-- 
2.43.0

