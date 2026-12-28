Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450848;
	b=UsPj2b2Lk8g2UUj1HeAllg0pu1d7xR1eiBiGb1kZdg6fKgJVGoAj929huIn90OprkbOz
	 1eOwGs2pLrmGlAbT8NMRGFVigFK7L7vxbbzsnEhuSsddGm7Ot4kJ59KJnFFDu+iH4PsAh
	 29xB1AOko2YFMArV5WRwAumLZ/XQ+fqSPN5YjZddwwMxkwPxR4ng7K3/YjWcN0mbi3iCG
	 Z9u4e3nc7yyToliErKGNy/7Aoa4W04HNQxEIYV4Vmz75nTCGpFet0+5UAMDXAQXS0Rz9K
	 0ER6e7gzAZ0ZDRJZqb4zYR8mB4hAun+RFXr6/zuJAWsax3UMd+761gHEpifhvTpD+Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450848;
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
	bh=Ldm0DarDoYG3f8LaqT//znrIEVJPalVpjsvKWNRfo+A=;
	b=CszUwEXYD8C5Zr+tm347A+ZbiB2Q/r0w4AAybYfwP0/U3TFyFIc/3x0mopHrVIKMYAuT
	 Eg4s1sZpjuj4rheOIxtL5viF2JNBjdm5VPSJUUZEUpFDiW23VKfgwHu6eQgLDufHlpusa
	 Hp/k1ePCCDUwYW52EwBaW2QdsRgysE4RQY/k+C7J5KshTRPzQ3MkAqK/tMUWO8u7lveiM
	 3S1mw5ONZyqwu6i04zlbk6ijUeP2N/f4EY+M/s4uz1jCP4UD8dJZPD8wSvbzHNVjyz/9c
	 /FSLjVFYkzA0wGezAuOI3NpZe4aWPW3A2/fpdJVezTosh7NLUxbMs/EwBwTjmCmgX9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cGdQJzgp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.8
Received: from SY5PR01CU010.outbound.protection.outlook.com (mail-australiaeastazolkn19012008.outbound.protection.outlook.com [52.103.72.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461EB606A31F;
	Mon, 28 Dec 2026 09:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cGdQJzgp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T0x1gVZD5GXwv4v1Yv1sKNco6aqtobfPa84oNILx1l9zGdsbYLx7uboC55YGM0YDakvrZMP/IHxFdtJrrE7ez/VHVpk7cfqYMdFiKMz1Tw+jME/FZph9vKugXlv7xbphkKmcs5fglicb7M3SalMsYgSDjHOECor89T84jlJJbpHP0OtuBlOdYrJ8p9QyGziKjIVQsP5lJormOIRnATl/Vr5ANsUpsCA1ub27TDkl8nbmpgOrkMoARfJrIudAO0GX1ylzGaoSNSZ9rAhdBM7znZqYt5JSE4HzNgoCrzq1Pcp1dm6YooOJJ4z57OSU+Tbmt2tYa0Ezir9WYSYYv/CdGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ldm0DarDoYG3f8LaqT//znrIEVJPalVpjsvKWNRfo+A=;
 b=mJ0vLcD1AE1Ikj5gxJmxTR7eHIfaZnqLqcwKSnqRbbNSsbyhoxjD+OTHxzXyVOAp13TdKe5E2sn35pcU1lo5TnnCmSe64PTs4irgAnq9yH98qCw/dgPZhriNtytR/+gvzJ1gfeiUE8NOCwWbZ5iPcTfJ3Vl4nkkOkSV5ExBzz5QypwngvPUw/Ejb1oOGLaL75peUrqahHWHqxL7dmYe+4hAdmwEiPrMZVdJjm8+87SWbik3fIHIj/y4fE3rpYDpBV5Ke6qPe28D/D4n2CJEiXuM2BARPKpBogHUi5v9O9Smu0K2YdacwQcMg1pdO8FB3sv8fMqAVwm3ll+qqZwNF0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ldm0DarDoYG3f8LaqT//znrIEVJPalVpjsvKWNRfo+A=;
 b=cGdQJzgpdF+IN4Q8duhWFSNDokEkphmHrmbyALsc06o19FZCZIp4LBEeFnwzr5zrW62+27LRQmZY8AOHoBzlocpMAJOo/SQkk3CIz5hI2fbnBb3VGjfjoeQ6JiPTn/X2A9jI5bcq7NAXsyLWn5Zc3SMZgGwXgVe229Qx3xVxX5mWtbU/JGH0BZ6pblvKUpoROYc1kD7x+nY9g7CL6P9dXUf6V7ILmNA4US6vt/dHadsh04MLidgTSGBm2NPEhJl9wSF+EBTnfFKtlMiQdpN7nybYQE+clgeyaVaeFu+W1ENEU5bJMLCSVHqpiC0WRQ684XikahNtgGfjhvBZ7w1t3Q==
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22c::12)
 by SY0P300MB0483.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:280::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:40:43 +0000
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c]) by ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:40:43 +0000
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
Subject: [PATCH v3 0/2] keys: Enforce keep guard when moving keys
Date: Mon, 28 Dec 2026 04:39:02 -0500
Message-ID:
 <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR02CA0019.namprd02.prod.outlook.com
 (2603:10b6:303:16d::23) To ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:22c::12)
X-Microsoft-Original-Message-ID:
 <20261228094018.38109-1-Edwardliu0214@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: f3780441-2469-44fe-68dd-08df64c6a432
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|5072599009|41001999006|261223233016899003|51005399006|12121999013|260925184616899003|24021099003|25010399006|19110799012|8060799015|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?0k5XuC87nmoWcKpmYem7NIpOKrXcFT3DGDfYw9m/YiSjyKWoAkICAJlEfifc?=
 =?us-ascii?Q?gMlguP0UXajvD/xcMr++5xUuvoPLBEvZwHVVKXRWro3kAl0eGLwAV8qtdwv5?=
 =?us-ascii?Q?AIKJh0eoXejHC+aBKVIZ/zHxIWC1QjvZUIX6i+ytsgWQqir+7ycrGz+utIdy?=
 =?us-ascii?Q?IXnoHUIajJdUHk1MK23/ySSDmkVVGP6SPOTKdhSMtS4BV7IZbOievqGaoaGK?=
 =?us-ascii?Q?Zxc248I2t9t2NKyR9aqNeQJ8uGjx2wAKtc1dcmFCgv9/4oUYNs81G9AfP5fA?=
 =?us-ascii?Q?L6pt2QrKjPz1JSBC5Wugu57timJa64Om0+WP2AmwL6w6EStDu09bprr2Hm59?=
 =?us-ascii?Q?EjkPCKdEulejR/azWYXy20cCC5ZbDAZFawcHos8O0Zp6KG3QGAdAwKUzdXUD?=
 =?us-ascii?Q?udIswxT7Vxhe9an15iBP2i9eyVZuTLO9FvM1VfC/BBI4vG9xV50E5W/HTENM?=
 =?us-ascii?Q?C98gcPV811szOeE8LLz+SfLs3/SWsjZUzdSWz/TefSZySxlMy3exJxQtoikq?=
 =?us-ascii?Q?52fMkcVB9c+aKxd+tJugEY4GNVY702Rt5rewy1DMyqC6pR2NQEB46m14fAH2?=
 =?us-ascii?Q?U3XHGJ0kzGxU5z2zh/1lpgR+qppO10rkUE5YpfEAT6mOzTtR/vXOWZN4pMcf?=
 =?us-ascii?Q?Aax9ISOz+XcFCbqm+hutJaVDZrFGnY/4Rq4fQqhOgh1dqfuClpuH2gH5g4vG?=
 =?us-ascii?Q?nxmA2Aq02ohPd6iPgUvvTPKqcvZHoTiMgc+o9yhC7T2izb01WRZ53LgqB7P/?=
 =?us-ascii?Q?IqfsgaQaIpRq/Go0LsX4csluFloj7hQFBlbT7bSJohQpqUfx7fr8HbBS4Hrb?=
 =?us-ascii?Q?Lo7avU+72qh1WFjT38z9elNcE30kQJbTMiEdQ18kslhoRudLqJQo9uExmxh7?=
 =?us-ascii?Q?lVUFYoltXY6/qnYf9nrXG7ohmEo+KQLeJ4gvREGqTR+gD1OvrYCuA6mu6gI1?=
 =?us-ascii?Q?D1fxn0S3ISqO8gTS3XHeclylm4J7PflA4YunKJIPm8Xy30l5l/3hQg1SmNiC?=
 =?us-ascii?Q?2JGQiu02iMEXAj/KsT7BSuLRTQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Wi8+g0EeW4XgShrOLQISie1m2vWd/XGfN89EkGpDo22BmTDElrLRb0EWCPCv?=
 =?us-ascii?Q?v6kgirek4irN15L9eRjknGKcRI+UScNlLOBlN8aoJCUMQ9arwyZjX8S9hxTw?=
 =?us-ascii?Q?UIRaXnKcjLqynWT9PS3ti4APU8CKamKMA49Tqefbf7iUjq7DSqyFnssjYgYG?=
 =?us-ascii?Q?aNriKg0NeG6IR2Km/Ipc27lhKIUPGX5bygvfjpgPj649vm6YavYH00dq/9Cp?=
 =?us-ascii?Q?m/yQDYhb8pcBFB9vXQ39ZjMQAyVGrnCT124/jenFwmDosjsND6iT3yCBVSVm?=
 =?us-ascii?Q?IGQ/jF7p/IxBBuXEFfGD692CTqNOgL0R3ukmEvFp/rul0CGbvN+xUJCi7+W3?=
 =?us-ascii?Q?WL6wnb/dPxK+oZlEILLku9PatfxfTRlQBxx+GP3BwYdUpZ2mfqQKy2DWvGIL?=
 =?us-ascii?Q?qs6Y5XCO4kz/1p0NBVe+NUlRkw8k11/9hJtZZmuSXZsEiHsP5jicl3TUkWMe?=
 =?us-ascii?Q?HLmbYhRJTpBuHzCY9Gf8wEO8FCUYZkMOuwokHrDlmL17DG78gHCRjDeXvwjE?=
 =?us-ascii?Q?+Cv2qAdTf1DMZTxndm4hciYj2VQ43aJpJ3JuvCILgtoLr+U/PiivsxZ6b42e?=
 =?us-ascii?Q?CcW5ujz6cmGIAN75pkGg6+IDS6zgX0A0y+DhiI01Q0NGbCbZMSDo+Nwbc3HE?=
 =?us-ascii?Q?ZS36wdM4Zj5wXV+GYNhJ1isJavmlIqONGaZxlTMBfkbN/ZOoc/GU7wUsTbp2?=
 =?us-ascii?Q?MWGlxibgYpdNkuzK/lfT8KBxqU+jcmMV/UmSJ1/Gsfkcf//fTSUe++7Vyfzv?=
 =?us-ascii?Q?3/JH8JpaZewvLeQ9Td9MNTpOXf3g11IUNRmVK9KQDRcjlZbvNswXJnVmDPEv?=
 =?us-ascii?Q?5MqiyggKVQDhro/ow0ccL7x19uk8G1Anmhr6cICELlzV+Jdl2ZTJwJUB2AqI?=
 =?us-ascii?Q?J3KZ6+TX8tacSMKsolW0f0LPPAtN21RG6SkcF9UXfumEEmKbhJ7lGRPSYHGC?=
 =?us-ascii?Q?kTit9o5TkNBULoPPoL8dcUAtRbPWvnB7pdCchgNQUuIRburTPHsATclqLoVq?=
 =?us-ascii?Q?qVfBRKK0VIOkSn1U4sXuAtmlhNshC8g1B5nKl+J1+Oo6hqSTF9P729ifO5lS?=
 =?us-ascii?Q?m7uHQgt9s+4T3wEsUuzVB761dDb4AUfPXSIZtgBG52kCnxT4UGwKHmpsPtB9?=
 =?us-ascii?Q?9b4VxsoROiIZLOnu3FZM+GlAqtHbtMkONQ2IloUvkZs141nWoba4PlePjsQT?=
 =?us-ascii?Q?FRXtDSJgfRHTMhk+vzwkoIL2vDcHlNqrcE+vzobHEmpv+pGnHSgQP1Dl01yc?=
 =?us-ascii?Q?BPjXOZgwYBOZAiunZYzJnMutBSnrI8CTFQ3BYVzoHVYaDF5P+BZmWjp/IcZO?=
 =?us-ascii?Q?unJPZ3cpSB4DBf4tBtuE7Q3HGvwTPyBGD0TYmPrWIHACL3i6M5hbYwfm0JDr?=
 =?us-ascii?Q?eHhnSbcO1PQgMQEq27VBnnWRsBwZt2XBHvIf+HzpJc7nJQr1xA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3780441-2469-44fe-68dd-08df64c6a432
X-MS-Exchange-CrossTenant-AuthSource: ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:40:43.4681
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY0P300MB0483

KEYCTL_MOVE can take a KEY_FLAG_KEEP-protected key out of a
KEY_FLAG_KEEP-protected keyring, although KEYCTL_UNLINK refuses to
remove it.

Patch 1 enforces the same restriction in key_move() and documents the
new -EPERM return path. Patch 2 adds KUnit coverage for the normal move,
protected rejection and same-keyring no-op paths.

The three KUnit tests pass on UML with this series applied. Without
patch 1, keyring_move_keep_key_fails fails because the move succeeds.

An AI assistant (Claude) helped with v3: it reworded the changelog of
patch 1, rebased the series, wrote this cover letter and ran the tests.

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

Mingyu Liu (2):
  keys: Enforce keep guard when moving keys
  keys: Add KUnit coverage for KEYCTL_MOVE keep guard

 Documentation/security/keys/core.rst |   1 +
 security/keys/Kconfig                |  13 +++
 security/keys/Makefile               |   1 +
 security/keys/keyctl.c               |   2 +
 security/keys/keyring.c              |  13 ++-
 security/keys/keyring_test.c         | 121 +++++++++++++++++++++++++++
 6 files changed, 147 insertions(+), 4 deletions(-)
 create mode 100644 security/keys/keyring_test.c


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

