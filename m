Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450884;
	b=nC5OBCmx6U4OhVQCZ3j6ZQ/r9JwgsqMZrRLpQ1nNdVx0VQX5Awrjin8ysWaOdUKx8Z1z
	 zTA0pwOF8kqjWquGLMzmB5gRLrF8+MEQUu825Rg5xcBUnFudgxv4kZnqxCVx3usxLpGB8
	 Ts4mExOq8nIk5WYG1lHYROiLLmhSbBIIhIMy4vzrRZkCzhIYKsPAfakEkB/ny3RR+t0Z6
	 y1/UDnb2ut+d0cXEK5Ixgt/1VX4grmk8DiSxV9ceCyINVvCVNQRMo8fAgniYeREW699Ey
	 n8E8jUL5bOUSbMtFUy5KkCPme6tN7c0WdxOG5HARMk8Wt9474tQ1qKQLtPzSatVCN3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450884;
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
	bh=iSOPlTWALI03ozvBbBNHZPLuBinqZxMPVospReajtHc=;
	b=l07jFbIUmgKfHuwzofaKPKbnCZFlsv7wxM7jLqWNJrrzgUT6Z9/5PNqZfokyCeoBs3yT
	 gg/O9MrDz1vv1aQme5Zn2q96CPzSAKfCypHw+yAUanm4qwS9VgYDF3rzLkpdljF1XjT27
	 J4UcGRJfx0eN9Y0/i3Br8s4WrqDTXn+gOyYwXtLtSfzYZSwGKbqgEqItcb25d8W4HNh0U
	 4KXojfAAoc13ww09ikYWtzolZPK8jRJW9zgq8PhO2qIGDWGhmKkYPOcrtCXN1Uob4lr2P
	 BxkWJFcguOt+V8OtW6sBcgyk9ZlpncgWbGHweyanWoPUU8jPCaW9EV5/1XZIZ9LxfLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dNWq6WZy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.71
Received: from SY5PR01CU010.outbound.protection.outlook.com (mail-australiaeastazolkn19012071.outbound.protection.outlook.com [52.103.72.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CDF606A31F;
	Mon, 28 Dec 2026 09:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=dNWq6WZy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ilAWDdTFYsvUo5amKqWdqCw7rudwff7w1/TcqfdLo28/rD/VLUgOorQJ5h8IYEgqRqamUk9dnRUVkXJgXWReC/oZassDvuqvFH/dQxe1/HJ/NOB5go9jGjXbxBFEqzJ51uoJg9i4Sm1vYDHoUqtkc5ALtnSHIwVMbEJYFqsyfRLWKDUFdUC+4e7Y+uaNfSBrVcrIwMFYv0HW8EHwkspc0qTq7ld8JOZIKCirOfFagwcsyAsaqfeUDYZ3oZKgDrmCLCcxGOwCjEXZEyj1cwV+MOoreUSkq15bxOFHLq6dBKKO3zUwkHFulu2hd2bUVN9mEf7gLNpOxue1X4nd4og5AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iSOPlTWALI03ozvBbBNHZPLuBinqZxMPVospReajtHc=;
 b=GnVl6YKADijsuZD3gqZqvw4+H1AFOLD+hQ5cFln0c8kB+k0xHrASDB3kUbRNp0ht45Pnc3VlpbkJChN8a6zD5080AsereL+ulE4IcDU3NJ1BLibJYkF7Uu2c6uuLYZRj+fxBRWDEoAu8k6DO4YgEkRbQXHXzq6eslt4NU92hb5Ltxqw5DrSN/LTN7XGwmbiRPPdpxzXcFLWBUmhrdV6OJf8oBpNyY3FTQDN2wFg1/PZGmgp4D5x8pxZu++Vsj6KKEXNiR9xEQ9skwCAwDJFPOHMRxrd9WCI7YTMgf0bZ+Q3Jow/xBOJGUv9pdn3KAXGYYfGjc1O82THm79dsMjQn9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iSOPlTWALI03ozvBbBNHZPLuBinqZxMPVospReajtHc=;
 b=dNWq6WZyYoskTgu/CLsHCydlESPREIdV5Vflhpq0XsXokQg1Zclhwsa9OEWt/A1BfL3UvAnsPmggkuxEBROwKvD2nUv0NKW3oKA97bJwlde9EMv7t42fdJlh/xooqoQT0fURZzaXoGOdVmhLIEqpWRU0pzbaGAspt+IjeJjC3tQ4G4cddqQpJfd8YtOmJUd9pjBS5lpMZZpcMkJbnwRIaSP4/XosvRhPwhXTIOH7gy2LpienS4C0G/OaxWFhf9pSsPLEfJTALBFB52GXP5K0R64e/C+hnr/vJ/ZNdbHp6rH7F1zds+tzJmDpjImTPmsutwH5cuzC7VMmV/O2izrP0w==
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22c::12)
 by SY0P300MB0483.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:280::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:41:19 +0000
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c]) by ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:41:19 +0000
From: Mingyu Liu <Edwardliu0214@outlook.com>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Mingyu Liu <Edwardliu0214@outlook.com>,
	keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v3 2/2] keys: Add KUnit coverage for KEYCTL_MOVE keep guard
Date: Mon, 28 Dec 2026 04:39:04 -0500
Message-ID:
 <ME0P300MB06184CE17E7E9692D2042757AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR02CA0019.namprd02.prod.outlook.com
 (2603:10b6:303:16d::23) To ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:22c::12)
X-Microsoft-Original-Message-ID:
 <20261228094018.38109-3-Edwardliu0214@outlook.com>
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
X-MS-TrafficTypeDiagnostic: ME0P300MB0618:EE_|SY0P300MB0483:EE_
X-MS-Office365-Filtering-Correlation-Id: 66989417-3a9d-42ee-a88c-08df64c6b952
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|5072599009|41001999006|261223233016899003|51005399006|260925184616899003|24021099003|25010399006|19110799012|8060799015|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?O6c5plQvLwzKa0STKnXDCu7QxOzeQk6u7JL+u81b998GJJO3WQTMwU7hcVj3?=
 =?us-ascii?Q?gH985oMgDiDeSivne8blMs9/xPG7fQJCQ9yMfUma3WaLHK1JtDrrdAow1x0p?=
 =?us-ascii?Q?RHMOXN45XP52kD9fFtvEppi73CFF8Fl8JT1R3brPrmjn6ISXiJ/fBCim+qwG?=
 =?us-ascii?Q?8EFrLtbUYd8A9VD3Yq4fzOm6aiBRdLV+sRqTpuqrTdfuqqJctt7hmGdk9n7S?=
 =?us-ascii?Q?NANAiNxXugHzxoNyOiw77mHwxrdWNjfxzyZ2ZlJesPdwvYxcHXSQs38/4ex0?=
 =?us-ascii?Q?Ub1tbriMw3v5Zsrn7f18lqUXuRQPwy8xMKtQp2PwuNxXRnhCPeZ/v7KClKKm?=
 =?us-ascii?Q?48OcHPz75U42PAFWsI3Q1obWf5nnTzbSNHVw9pMRTJk7gyX+Qoh+4wURUxtl?=
 =?us-ascii?Q?aEjHrtMUmJvjIcYphxK/Cjx9VHLGJj/gkrM/Q2ij7VdgjPdxCnujY6+gumsw?=
 =?us-ascii?Q?ucVtJQX70yXaZkqOEwwfYceUKUcczwQ/IpvHlo4b2dSNW2C4L6qhva0fRsaI?=
 =?us-ascii?Q?qGWul3ScfDD92XxuM25MQ6lSsXoBEMFDH5O86Kk9ehNlovzOgt49BQUxUSF8?=
 =?us-ascii?Q?iFGJVgjk/R5Pr+i/hUWn/VasZaU+0Yqo9zSDkDaNEWyV6D5g5n54pPEMpVw6?=
 =?us-ascii?Q?/kYV+ssuwe/S/+L7rmZVA9WzZVct8/UsUcEymnolDkPXyCGt30UnAADrfGYs?=
 =?us-ascii?Q?5HQB6uwg9UnpUL9215l5ZZrioRBWPFdyynYH1HbJ5/u+l3E9VC/uRfjwoyzx?=
 =?us-ascii?Q?1f96xlM6hNmgItwhaxXvD/zzbUrAm08T+0IrbnI+xptUpta0ZOaDlkTaF9Oq?=
 =?us-ascii?Q?Bp53FoMGehWWNwO08e/WMB4tQVPNV/d9ngSZCpeV5O+A9Xa2HYA6DYHLqDvO?=
 =?us-ascii?Q?lpWW0rQJ6svlwLhhrxbjkfuTGD1o83hNRk+c1YiMFy8WjiukLleI0UAxKV7W?=
 =?us-ascii?Q?aRvuyIE7H7bPu5AeiWuc3lAAWapIJK4ybdxx8oiGEIjQH4RBdCu9878mnW7A?=
 =?us-ascii?Q?VHUT?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HA+7tiLlh41b8piUZT3MvuzBmGuXolfZiArcy81BtjIXquswES4bu8RYNgLY?=
 =?us-ascii?Q?oR3M7Q/7iiP+6WAjULKrfq+aQVgEqYb3xQPsasJ94MW4ZD99vQD5R+oyFH9U?=
 =?us-ascii?Q?xP1HkjwBbloIPlMIG5SBVwWcUexdfNg/EovCa3fqgomCSWGWYQon7S3wiM8G?=
 =?us-ascii?Q?xtdIaEGGqziM/wjx8tRF5TLDBFwUeZ2TaN+3KrjDtAx0yUXxS8lU3ACQkmH2?=
 =?us-ascii?Q?z3IfqILuBU/naZxNsA0WnNXe7f59zWf6f2tNWpyL+HGy+kavjC8PSl/BrPmh?=
 =?us-ascii?Q?hkTpk4IkNfOiXdhgwj/xKbVRPHKu5421hQSH3WkziYOfu6fl1lDrF4EdO4TD?=
 =?us-ascii?Q?ZAl5JjXLf4hYreFSDpCsASjAKzwSs2dNKfR7AwCHSN+n26tH+oKf4BrOVosf?=
 =?us-ascii?Q?GsadcvrQKpeXnLsNPKiiKBIrHHfm/ON+zIg+S+ovzfdW0JBUylofl6KhUevh?=
 =?us-ascii?Q?DlxXWmuGP5Cfub8QdnISUi4uAzi7kXp0NybF2cuitNb+uXm+eJ9CGPwhj4qV?=
 =?us-ascii?Q?Wd/fof8vdwDOQXBkwfN22MiKnVHtx6AKmpAX/qt6Lv5p8xRO26s7vqUg7eyp?=
 =?us-ascii?Q?dU7Er5B4p30Gt2B9v7MMYEgwoQ43ODZIehf95trmbkULnCBFetQq8O7bPb6Q?=
 =?us-ascii?Q?MelJU9OHbevpxQLY9+bXooDlxfie/8PuUW6B+ydYM0jROoUqAINjH0rBk/xM?=
 =?us-ascii?Q?oSov0xUBcNz3Cy6iPIds+2rwEDqiAsdn4TskONjxJap+wqNAa4dCal5ghORh?=
 =?us-ascii?Q?9iQ/Og2ba6/JFeUAfZP27IJKinu7a5Lq5qCbVAl9kbr2MQDb0XQLc0kKyDZ9?=
 =?us-ascii?Q?/HLP4NKhaoNLos17GIHHAwwyQVnNXdozB9J3xceAZLX5VQfQa51z3JUf/gyD?=
 =?us-ascii?Q?WkYFp5bEX/dNX5X9R+6lYZzfa1IPEhTtUaPDjMOGYAwzatfb+Lx06SohS5zE?=
 =?us-ascii?Q?qNLhXrwWh7JtYWhn8UBoAjxaz2x2qo6SfyhGy4zm2P6T+sabbgkpH9IHJBkr?=
 =?us-ascii?Q?UkB3fAMObgIEGnDSjgWfPZUI7YoVmeVMxD1wEDM7HVjK6VDdGA297+Qki33+?=
 =?us-ascii?Q?8k6ACBORTrNsNzNNmeCeG6Wvj5GcH5FXMpgzBFZxmKQztHa7NqJn/i7SxLQT?=
 =?us-ascii?Q?Vq6LFMpOJi0WGvJi6DP9aLRWSmilcPhllTxRHG78tI9G3LwgvfLPD695Fd6S?=
 =?us-ascii?Q?kCUdDeELSOwG97XdTPhEeakO3F+8jzsSR9IOvw6ROSQWCIKRseWChq6iW493?=
 =?us-ascii?Q?rY6APRW3m64mzQz1w8KkcdOPy07S5BEw04ovUIx4bUh0fa3c19iy9OGFM4FV?=
 =?us-ascii?Q?ZZuN30It1Nyti/FSFG5Xf1anpar9rNYGLr5KDyMeJO0KRQMf8tetuMvbTdoJ?=
 =?us-ascii?Q?weaodKIXElYq8ph4i29w/oVcSvYpTABNgHXEIA2ClL1hdCrQIw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66989417-3a9d-42ee-a88c-08df64c6b952
X-MS-Exchange-CrossTenant-AuthSource: ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:41:19.0992
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY0P300MB0483

Add keyring KUnit tests that exercise successful key_move(), rejection
of moving a protected key out of a protected source keyring, and the
same-keyring no-op path.

Keep the test-only infrastructure separate from the KEYCTL_MOVE fix so
the fix can be backported without pulling in the KUnit module.

Signed-off-by: Mingyu Liu <Edwardliu0214@outlook.com>
---
 security/keys/Kconfig        |  13 ++++
 security/keys/Makefile       |   1 +
 security/keys/keyring_test.c | 121 +++++++++++++++++++++++++++++++++++
 3 files changed, 135 insertions(+)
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
index 000000000..0055b5022
--- /dev/null
+++ b/security/keys/keyring_test.c
@@ -0,0 +1,121 @@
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
+MODULE_LICENSE("GPL");
-- 
2.43.0

