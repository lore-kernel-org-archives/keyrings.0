Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450877;
	b=1Zf3tSPb5G+/0awUAtdn98HJEnB0ciK5UoR8xl9uhv/2mj6/344QqQRQpYlJoipaIjcv
	 rc1SN7K9iFFDa7e4oOIF4fe1hOdQICZ+H7b7rnOhQFceIJCvopm4Js9yHu64ZE2AFEeiy
	 BDVfjN3mMBS5ZP109HbzRFsIRSDOAD/whhspeDqP21j4a+If+l29kdSMTF7kQmTBjg4d3
	 ZQeuKXLRnDofWu0alPIyjicTZxFEXdmsvM5sjq/Tsua+Ry2RXWfdngA4sksZlEqmYT8YY
	 woNgja773lOQWGuN609u0WKNXzHkdp0Xa95IA8JzbGwiZB4QYz5eCsl+3tWgdd4+P2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450877;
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
	bh=HcsdhAdSwJWxlk+ZlPnYL4Pxy2uD6uOGmabI5GAajMk=;
	b=GvVHKbjSKnvfVhJErwZVUYY3YmQE3TGeHzRY0mtRt2Sc4FlrMbiyRKPIOaxu4opoe5na
	 IXN1BcSsqKyH9jcLTIdYp7t/vi/BdPR8b04DRb7nSEmnWZKdacU/HUoLzaIYXhU8qy5qO
	 P9rLxzphmCuwcft2YWg7qRrC2d4+dz43D5p/PO9s6lvcqZHO4sWtZBQcg5y6I+dL4Q0jz
	 Xbbj8rZfijYECOY+YU0qA4GpF/50V7aX2q3YRpV9tr9Op7dWdvN/bJFa610BNCae9WBlx
	 gxybK0UIqDEOiScHvGhvpcP8cY+bO80UwVonhqjxxAibx47B13nqHclvC2k4jV4genQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VvAqpgu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.31
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011031.outbound.protection.outlook.com [52.103.72.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D97606A31F;
	Mon, 28 Dec 2026 09:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VvAqpgu5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ii9/T3Xz1FVL9mGUhTxNBf5BvODjLl//r56o/hb73F6JYzl/j+ff8SOVaVTGd1BZZUnUGOiwuM5+WIM+i6P8Gaf/3VkperXsVbT+itwIPO5tgYRbAUf/3Qi65TQAw1A+jaUTGbhiBAddQnQF8GbF76bMT9GEu9mP4OfFmLfrpCT4LycvvmIDmdVx74CKpsGFHx5Jq8DzxKHACBdlQ5Z7Dmjva1dVPALe1xSPrnxocWe0NPBnEKEitPllvFTfE3wgvHu/Nu4uA9gSwFwyUAsDbKlkg+z2rwHBzfNyLzAG5I+ysR4/zOU6xRwt/4R0jSGAZP07yMfgDgHSjU8gDTVMsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HcsdhAdSwJWxlk+ZlPnYL4Pxy2uD6uOGmabI5GAajMk=;
 b=dgPi5q197GA8nQc6C9XmQJwJgLXm7wUkwJFFINdkal3sbH8y8kiXR96BL/k5QgtwPu266xV0fUDUpjchYzFHncFCnf4Nbu4Ys6QcZD8W7AujCvYaYfYpRRFLRbv9vGxYOjwM34l9JTWFomXVbwNu4IT0YVjWP9j9/zy56zI9NhL6paLAD8TUgyrwXcKGKKjx7g1WDGOz79ykO7fbr3Vi3gSDHyB9gJUuIHbZ6y1zeZRZPmCsiksfUOUgmR6SsG/cREcM5EzwKLvyvnB60tE2R8fGeyf9YFe4CpWxeOe9b0b5mhp2xtWX4JwPksgXKAxweP9fRXdMJGBgoq19RslDYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HcsdhAdSwJWxlk+ZlPnYL4Pxy2uD6uOGmabI5GAajMk=;
 b=VvAqpgu5W5SuMvHN9r5bs0xDxFOrLJ/46X1FZVpQKN/TOMcoKYqyT8rupiIS0V6F2WaIdgcOys3hStCiKuobWt2JkqE3pcXGhTJ1p90w541tr1jleyHmGz5AoxRYV+LAs2zOniYf7/GhW5tjpCxL60JMgeZMp+brMDf6EnZVoMWS1RIlvJOqmhev0isRCH0mYpZympj5otKHyF8sqzNIcAN/PBisvNIjvBDa0Xlh5V4nhrQlZzkSBeYNl4yarC3lZaRPuO2fpvfCBlXViw/ZHsrf56lkKQEMmlmz68KT8HoGoal2hf7NRNl+B8mZ6ZZDzNyB3GzsSTCV5OuzbJ47vw==
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22c::12)
 by SY0P300MB0483.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:280::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:41:12 +0000
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c]) by ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:41:12 +0000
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
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] keys: Enforce keep guard when moving keys
Date: Mon, 28 Dec 2026 04:39:03 -0500
Message-ID:
 <ME0P300MB061857E1B9BEB770FD493DA7AA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB0618DBEDFE7B0DB35A09285DAA22A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR02CA0019.namprd02.prod.outlook.com
 (2603:10b6:303:16d::23) To ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:22c::12)
X-Microsoft-Original-Message-ID:
 <20261228094018.38109-2-Edwardliu0214@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: cd09b915-351c-406c-32c9-08df64c6b556
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|5072599009|41001999006|261223233016899003|51005399006|12121999013|260925184616899003|24021099003|4140399003|25010399006|19110799012|8060799015|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?yEdDSf7IUJ7iz1McU1oEgte5o82erxecmixCuG2faXPsf7bXL0NYhOmWvNNT?=
 =?us-ascii?Q?wB1NrV4Vmmn380u7QHVKhEPH3zz4jOjCWryVdqf5L/Rd8AtfQVKoTrsOwFBx?=
 =?us-ascii?Q?Oo0mGog7zeuHnTHRAT2xkLQT4pKcmUSzRE/FUwUXBr6/m4JLTan+eXCsgidk?=
 =?us-ascii?Q?jxbFJI5MqbSgZQkdBCn9nq2tEpIRkmH2qoCwFbsZtKJPImefP0wKuKatbqiM?=
 =?us-ascii?Q?PIcM/hh7hpUMRZzbM91cqByXGQwV6XCMpuIq0yZNfeYbLrl40fm2Oe234yP0?=
 =?us-ascii?Q?Nu8hVGnS8qNbAInWdon76TcQ28MtH05QKbZzkupBOKY0R2W/QqtHJPEtrEg4?=
 =?us-ascii?Q?GKPnZr8U2o47se/qmGl4/apBcNYDh/JTAetDAEHQxqlboA5O45U/xspGMMdP?=
 =?us-ascii?Q?Tc9451pkcMl/mhPEV+GDD3SMHEejDBstaa9Fq+yh/fj8zRMWCqlK8LS4R+Ld?=
 =?us-ascii?Q?QkYGelBT0Em+ZfezOZMXbHEP218FnUJ9sYNXqwi9ilybUVf38I5VbQXbh7+x?=
 =?us-ascii?Q?wMYpXunpQQTr28jEIY+coOa3GvMXlH+CLsz4+vY9x/5VX+tCeKhwCWgDjK2p?=
 =?us-ascii?Q?BypZ9kOOG2/t4EB7YJvVVmgtT4AzwwWqyJLXc/jaWYSm8hDxZQfPg/8ZMRBV?=
 =?us-ascii?Q?mHlIwsJMWmWqgfHEs+XIiCQa6P2+WX4pjOtAZAi3Oeni4KuKWjaFDZUOpmnN?=
 =?us-ascii?Q?sw7M0cNBUQlnZrGHnNwGR8pxfaalcyc0ucmQspMVMYVx/0ZMs7hrc1QZ4ce9?=
 =?us-ascii?Q?64oZR3FLT4zsPGXEJEWKDZ+syxECyPe2yKiqXuhhr24S1vnqaTRJifS1zHxt?=
 =?us-ascii?Q?QDm9Xm3AYHXqYa6jmXQkiBWXvB35uJc9D9eupNcTrSCO27VyetYUui8CMUZa?=
 =?us-ascii?Q?pQEkVuQB4OGZIqDI/oFmYmUj1tMz62jNXNleRXqX/YnwAdBUMsI0CoutHq6/?=
 =?us-ascii?Q?ImGxbpu7Z0giqRbtakB8+ChvA05fD+NjNG2IFxXr8uM45w2MykR444Pvu56B?=
 =?us-ascii?Q?5mNIIxL7paflIUs9oUWkDkXEjQ=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A4AeE6YWnxRiisy+C/X/oY5l7MI/rommatohR0PCOhc/ox8WT3zcz8c0J6wq?=
 =?us-ascii?Q?TT685bRzP72kgMix5T7ELTWVJOOtYkD/bsArsdN49qhBzxjS/HNNjoZ72xGa?=
 =?us-ascii?Q?KbisGfFqbmX0CUNkXCv/D/45uZ7bYn5JLONOCIapEvmTBkWOFPzmMgfRV5/U?=
 =?us-ascii?Q?mdixaf8Mtgz9sf1XIRL2I8DGVcxxUf+NJsqL5UpFf7QYQi508oSGb0KduzRP?=
 =?us-ascii?Q?e8cfa9TSVIzMmalhefxFkkn+3simNjXYRrru85PsjECX0gnN23bE1m8jR/9J?=
 =?us-ascii?Q?fCAk36AvfU/tkA13NidaiUf0iH7jsgGWlq8o/0iCv92FH9Qqg9L+elWdWtA0?=
 =?us-ascii?Q?74nHLpqAbVkcPROtc7Df9S5W8uJMLdsTWdhgRxcTT6y210unsO8zvzjCOp1p?=
 =?us-ascii?Q?UVZ2Q2oDDja7Zs8nsqsV3N546dtHtnb+RzaLrrKMrAaTC91TtNjLw3hhl7rB?=
 =?us-ascii?Q?5jpchbz5nblbHz/9jMvXDenY6ze1vYO65gBxqU/zsR/4Tq6qsgx9QtpuUOts?=
 =?us-ascii?Q?+JDZinLr/R88MqMyI4bkb2xdCAVTioRsWmRrPv6jnCa61UAfhEdODsTgnREa?=
 =?us-ascii?Q?t04pQVuDuGIQIfQPEVnexot/V4Y2BMsimqbxlzYXEfjaVmsitSC8CgFYY7UJ?=
 =?us-ascii?Q?OiDn//TK5xjhJ9Ze0LfIgtsqHeqHg7wdig4CgqZuKmgx6AG229CUjfa8xbms?=
 =?us-ascii?Q?sEt0GB1G23NormCypKPDaJW/lhfjIlBFbZiBZRaxhhFkn6m2+RNc/QiuInim?=
 =?us-ascii?Q?bOwjnTc3D8YgNVZCw9/V+lZo99vV9Vft8JYBn7JMj4ccjma+z/8GWDiqDulR?=
 =?us-ascii?Q?Uf58XvzEGB5F4YNjgqB4HL47+Z6tY1Njo2QyNp57lb5cNaFNRt2sMnlcHADR?=
 =?us-ascii?Q?ozPhHdbypjQQbtB3PgYV4cx2WVTpkZepffEJb4p2DnIKAnDxyvReS9MoowNm?=
 =?us-ascii?Q?WDSIhF1JIVN6ntVBxSrmajOm+iPUk63QXm0xXaSK6rCjd4nho+gPvso8S2u6?=
 =?us-ascii?Q?Xjow+722YoZO2n+V2RmwxCuciQguJwubF25wOKL1oHCljApvLEYDHkyfSWc/?=
 =?us-ascii?Q?E+Dl9XHzYMG5heoMjpEzoSxoZIxGqZgu60wJxYdzzcLa34PS8wgVT4krYFmF?=
 =?us-ascii?Q?35OT8NH8uD6h05FP+vvWXw0uBsQGv9bcodaRTObfk4b7CUcy9HBoWyLbOjGX?=
 =?us-ascii?Q?+p/qVQ6Z0l8RfauXQZOYD84sg+NDoP+BdrWgJuX9sqf+dzCj5FMv4tDfb+ww?=
 =?us-ascii?Q?ZeEizDqIvme4vd/zZalwf/VEM1y3MfmO7NDUFsIijMmVbc3Cjz2fH+UzxGE4?=
 =?us-ascii?Q?2cg2vc61xz4AOETqpEopUl7PSFEjKdltpsKFstnUtH3kVoWM7ZuWB05J+rNq?=
 =?us-ascii?Q?wpaSJD+fhp28If+OgQkz5FjsZuCdSd1oJ2dP7hAqzvafwa6Mkw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd09b915-351c-406c-32c9-08df64c6b556
X-MS-Exchange-CrossTenant-AuthSource: ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:41:12.2185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY0P300MB0483

KEYCTL_MOVE removes the source link as part of moving a key between
keyrings. keyctl_keyring_unlink() rejects removal of a
KEY_FLAG_KEEP-protected key from a KEY_FLAG_KEEP-protected keyring, but
key_move() is missing this check, so KEYCTL_MOVE can be used to take a
protected key out of a protected keyring.

Enforce the same restriction in key_move() with -EPERM when both the
source keyring and key are protected. Leave same-keyring moves as a
no-op so callers can continue to use KEYCTL_MOVE idempotently. Document
the errno so callers can distinguish the protected removal case.

Fixes: ed0ac5c7ec37 ("keys: Add a keyctl to move a key between keyrings")
Cc: stable@vger.kernel.org
Signed-off-by: Mingyu Liu <Edwardliu0214@outlook.com>
---
 Documentation/security/keys/core.rst |  1 +
 security/keys/keyctl.c               |  2 ++
 security/keys/keyring.c              | 13 +++++++++----
 3 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
index a60b2f725..580803b1f 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -616,6 +616,7 @@ The keyctl syscall functions are:
      A process must have link permission on the key for this function to be
      successful and write permission on both keyrings.  Any errors that can
      occur from KEYCTL_LINK also apply on the destination keyring here.
+     If the key and source keyring are protected, EPERM will be returned.
 
 
   *  Unlink a key or keyring from another keyring::
diff --git a/security/keys/keyctl.c b/security/keys/keyctl.c
index 22cdec278..e3b1ee5ea 100644
--- a/security/keys/keyctl.c
+++ b/security/keys/keyctl.c
@@ -588,6 +588,8 @@ long keyctl_keyring_unlink(key_serial_t id, key_serial_t ringid)
  * the caller Write permission.  There must also be a link in the from keyring
  * to the key.  If both keyrings are the same, nothing is done.
  *
+ * If the key and source keyring are protected, -EPERM will be returned.
+ *
  * If successful, 0 will be returned.
  */
 long keyctl_keyring_move(key_serial_t id, key_serial_t from_ringid,
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 5080047ae..af423a8c4 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1522,10 +1522,11 @@ EXPORT_SYMBOL(key_unlink);
  * some of the user's key data quota to hold the link on @to_keyring.
  *
  * Returns 0 if successful, -ENOTDIR if either keyring isn't a keyring,
- * -EKEYREVOKED if either keyring has been revoked, -EDQUOT if there is
- * insufficient key data quota remaining to add another link or -ENOMEM if
- * there's insufficient memory.  If KEYCTL_MOVE_EXCL is set, then -EEXIST will
- * be returned if there's already a matching key in @to_keyring.
+ * -EKEYREVOKED if either keyring has been revoked, -EPERM if this would remove
+ * a protected key from a protected keyring, -EDQUOT if there is insufficient
+ * key data quota remaining to add another link or -ENOMEM if there's
+ * insufficient memory.  If KEYCTL_MOVE_EXCL is set, then -EEXIST will be
+ * returned if there's already a matching key in @to_keyring.
  *
  * It is assumed that the caller has checked that it is permitted for a link to
  * be made (the keyring should have Write permission and the key Link
@@ -1549,6 +1550,10 @@ int key_move(struct key *key,
 	key_check(from_keyring);
 	key_check(to_keyring);
 
+	if (test_bit(KEY_FLAG_KEEP, &from_keyring->flags) &&
+	    test_bit(KEY_FLAG_KEEP, &key->flags))
+		return -EPERM;
+
 	ret = __key_move_lock(from_keyring, to_keyring, &key->index_key);
 	if (ret < 0)
 		goto out;
-- 
2.43.0

