Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798515710;
	b=f67NgliinKu9auKfGlQ7ZVp3abfFJRbF2mFIa4t4ul1Tf46wCjIXfMbv+f/y/50d8co0
	 jcxszVilzY1DSCS21pRCLleUdseob17xIRLAlY7rkb6g+BOall5BlRdm7Afetk47ZzjYs
	 tgKiVtxIkPJj39c6sLlGULEkt2lZ4UgVhARjrcexM12SE7KOlM3Qq9RvnpS/PlFn1l3yi
	 lda2DOb5eKSh+ROO0nePsNLu19ME8cpNafg1pHIHryLvZ49debGeylTk1+Xr9zN1iEPWy
	 cU3m2JX60z4g10PIa+peSynsQwZtmg74y46E9GbAUrwAz5iw2P6uVjlbo6JRtJlmz6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515710;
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
	bh=dG0zRAclg4+jjiv8sYM1+2ZlU5vVF9F3Qpj1bSw/+rg=;
	b=svU2evHdld+v72L98A8Hvlpwf1xywM6pBWkpz2p3DWAV+xBZ1d1seOTP6MVGDN5vp/qV
	 hvl4hgA5V/qvu0h2FvKSoKKhVfuBPYe1CLIb63krJjX6rfAL1MCMnAIbIZViF0PzG6oXg
	 Tl3TOLc0M9q+qm0dZaSvEZKUJ2XXVlI/11rbAB7bN0LGvE3Nng+mmvGE1NOOT1b1q97tF
	 9JRN2fX4Pm4TUHOVN5pEKH+q+ZwWvNu6+aH5TUgS0sfDPjU9J33B/SGn8WDf7/PsrRm4K
	 vww1XMOHPbzgWp63lH3fE+NTIz/9YcdSnUP3+KOfJ75mqrDIBjPgdpzi2CCYyyJ5MNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=nY01uBUo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.31
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011031.outbound.protection.outlook.com [52.103.72.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4C5606A31F;
	Tue, 29 Dec 2026 03:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=nY01uBUo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a65crF3xt4RUJYtgHQElfNBsVtdrpA2tBkW1tATi4LuTtyu2fcqt0XA9FTerEwP9Dw+s98p3Ul9j73nVR1cWh7Yto+gA+0CNK7srtgCMxfM5s2p5/pr5xjJBKnqB9X+WgIzwEfWU8e1f1rbcyf+CocYP9L02EqGdQ+1f5jOuGQXarmncVjHty32/Hi4OHEFL/TbAjdL6Cu+dxSSxRmtl0AZJ2JSIhvi+rtBCKwL+akNqwC6m0V0cL4ONqOmzBxMsTmpsWxef6es0SngZtqHGr/RsgFO0qjoQrft1dWLJe0g2tFhoiKrcTI/RcRFPvEZkgqMcd3/OzpacW6NltchfEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dG0zRAclg4+jjiv8sYM1+2ZlU5vVF9F3Qpj1bSw/+rg=;
 b=gy5UIWcQYzqS48VShFVIxYTybRl//bIgQBWg5y/JZkGKIF8OiOIcMXpj2xby/k59+EZ2aeOvx2Vwtd5qxzo906PlZ3b8XfAxUFjZvTviBk3yKOICksSJcDPQQaX/MulhaTHCLMG7bZuheF5ccxtQnUF43ywBI0BWgKShE4/seF2IntgXiClZTeNvz00APr+ylzYYwu9Mb1mZwHxnq1+m3fdxA3zfZUGg7YGKBg6kAZD2rRfJmwwo4BnOR1XKlNwiKZdv7SaYNvATXfoMs1P4kAtXOPQmaV9OqWLV1dQi8jUev6P8QRtOU/EYZfniDSEQ0DA4Cfz8TgfO/05iJ/UeQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dG0zRAclg4+jjiv8sYM1+2ZlU5vVF9F3Qpj1bSw/+rg=;
 b=nY01uBUoSmR6xPsvGJvUu7+uRjd7fQSEZySPkcaKABm1JEFQ7qh7P5oQvcDIttaGXFHm7AclO0xvRoWp72BQn/WrVP1GLGyxUTnLbcPWJMRqX0DXuit4k7tHybt3SNzdYN57MbX8aDlH5rBoAlBFdzg9zpzhkKGxI4vJptLHHhuXghnOHMBoViYl3YR69mX9IkGmbo3k/43YFLQl2xY6FshsW/3Bf3EIlKfmAhq+p8SkOITsYrwLt/nIPOMujuzGbrPWiqvd6CbtniKIkCmo+tt+mRpiGSeVGwAH3Er3QnXXnaH7PcZZnNp7mDBqFxex5uKLxt8Rr6KGlQlJ5DOKOw==
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22c::12)
 by MEZP300MB640354.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:301::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 03:41:43 +0000
Received: from ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c]) by ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 ([fe80::40c:1bbb:6484:38c%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:41:43 +0000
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
	Guicai Ma <maguicai@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] keys: Enforce keep guard when moving keys
Date: Mon, 28 Dec 2026 22:41:06 -0500
Message-ID:
 <ME0P300MB06185D5F57F76AAF9D386CDFAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
References: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:303:115::25) To ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:22c::12)
X-Microsoft-Original-Message-ID:
 <20261229034113.51489-2-Edwardliu0214@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 30696a4d-9455-4389-e7ba-08df655da7f8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|51005399006|19110799012|23021999003|25010399006|260925184616899003|24021099003|15080799012|12121999013|5072599009|261223233016899003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?CGQ2/pVxGIj68nAX2fP40JSfhp8oyUg1+bQ6QYNLsJ+5mtls46GjJN1veN0I?=
 =?us-ascii?Q?VllgrkMz8uAGTQ1OlWePSdbYEuVoCDV39JS10Sxhzl41XU7kaM4m6BFJ4Hti?=
 =?us-ascii?Q?jp//lmDzCt0cs+EZXp7v8kIVpv1cL7flI9/C2pd+dYTR5WTn+wuU7RboKSmQ?=
 =?us-ascii?Q?g9foiSjuT0Z71xkeIXXXlVehCnnOH4qDV1eNvhUQEwzpmVxNPeR+WAkzfSzE?=
 =?us-ascii?Q?8rsyVJ30r/WpS9HpHJoH+SEH4AjtFSsSEJLYbN0dE/RM9hr4zlVCdCUQOliv?=
 =?us-ascii?Q?aaMOKFgNZZXWCCo3fY6kfTx5reDooQjX6Dffx717+7GUnkZ6MuVrt5nnb+gy?=
 =?us-ascii?Q?5SPJ4W3vKQne9X901aDwhODPkPRihbipGAsIVQP4dsfh/u5qZDlJ3zXFkFcH?=
 =?us-ascii?Q?nQrgchpWaVVxOPgOZ0VoMsiJXsOj6C455mYWq18Y2I5O8ZZfHLofOVaAyt9d?=
 =?us-ascii?Q?rqMQ/mqDt+V5D9vKHDXLAY7hClpBEqYhsgrNf/mLFKXh5fEb9lyfUVvMKk45?=
 =?us-ascii?Q?CHYstG/jrPfYe7EaxrEm4Ficu7L0zR8poblMXjAtM84gFj8zUzyo8Y4WzwD+?=
 =?us-ascii?Q?ERrRoyEi/z01CKpuRiP9Jwv22F7+oeSlzZkWQMR25PXwcUp8kZJ0fzFzY3U5?=
 =?us-ascii?Q?Ka3nvAkzQpslHCMcfbChSBCqc8End+yeLavR8ASMR2tPhntSMNTaz0PuDoOH?=
 =?us-ascii?Q?hYybg/zuChYw9R4eBeJDgpx5SKJHJy8aPLF+8AVt0piT4pQajV92wUsodtjw?=
 =?us-ascii?Q?BIv7B0kdDr4FbWFfSdwIs007NBURN6/GDIsVFMeP8hvwaJyAIlSbJ6TUDyIa?=
 =?us-ascii?Q?UvZsIcVf8hOjkyep5/ShZiHbsa+VWZMdNFVAmmZPUsgZknTSy6objlgTLAl2?=
 =?us-ascii?Q?uAa7ZekDUhMh7Yj3Q6A83TqhmlqBJz0nh+UU2V89LUPJGu8GYnD06dxjTvfW?=
 =?us-ascii?Q?+LQx8sfDeOeHb1y+XYBx36JS+KXYl845v/Tnunkd+8yqVbDtcvCPEx1t8K8v?=
 =?us-ascii?Q?/cfr?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3QKTTw20hZWGMNX6FWYe1d48lDajqH8af9nVJSZnipxA7/Ui+72mATI32m6g?=
 =?us-ascii?Q?S4ew13S+BqBxlyZFJjLj/n/z9VdHyECddGc+aBf60R5bnBi5XMouOsYhXdVV?=
 =?us-ascii?Q?R6gRjPlEfBvmCHbTvGkQytBj3yadPwX8epQdCzESHjwbtI0who3NfiFCa9GE?=
 =?us-ascii?Q?FQlK+IqWMGNh6K7bkv7ZB6Ee6KL6zBuNJyovHXRuFhlDI1ZJ+IgRs/cZqHqn?=
 =?us-ascii?Q?rbmovXKG7MsgBxyrsfKgqueKtEx4po3KFyKORYvDEgCbJ4+DsVd6i/8e5wxd?=
 =?us-ascii?Q?mNUhjRGsOG/d4vVdYdilC9bLgnGXKZv7bge460hJu1d09v0ksZGZkxQ/wPpt?=
 =?us-ascii?Q?FjjHRtQgpJ3/+J7mW+OBnYNf/YvSssnB6XocM+1yfyybZytUCAX88pRKXisu?=
 =?us-ascii?Q?I+4WokBJzYJYuayI3J43tdhZbNLctbvAJakNUoM/7Um0A+8RBBa0VcZcztv0?=
 =?us-ascii?Q?pK0qV3Vl8eUvAIWgGW1/ToXdJCILLfO0H5bLqMcUC5BzrY4i6klaB65f/+wB?=
 =?us-ascii?Q?wVr0R5ZQYfjdHJJFfL8RfXxg1xNaaBaugmLWdfAXpUKeiN/KUPXSDPJwIn5D?=
 =?us-ascii?Q?T4TSdBgokVZQ8TmAW2PIYn6TGZP3vbTlk8Od7CJNFWkVDsqi8ODrJ64V+CRd?=
 =?us-ascii?Q?0WRNFC+9o5cWXhkY+7OgTWQBjup0ob5WMB4V6YD6jy2x06VJFFe5cmSORrQj?=
 =?us-ascii?Q?91oiOGgIh5rCyo870BVfaeRxzJUzVePm2TG0B9UAdXH4+CBkaXq22rOS7uZn?=
 =?us-ascii?Q?I++KN46x6Fa2ZpikBulQNkUjKJ8RCT70oZid6LpHOMSCuYWt6QtugxJluGUU?=
 =?us-ascii?Q?YoBl+UyHwq4lz9pWlvbg2ZyXb0HwEhf71K2LckXjyrjApmokKBSREhbLMIBe?=
 =?us-ascii?Q?ARzCogfHjqvSzrjkVUbFhKeUcbnGK/FfcA2fCX8rIB5dJZNFGS7GHul1IGxA?=
 =?us-ascii?Q?2Ln/3/Y61HFwKb4yeuE9OBy3JFDdtOsZuyT7AtWJPj8ViL3/YyUDg6HBEv29?=
 =?us-ascii?Q?9CaIEZeG4NgJJyyrBsl5Bh2C+AIly/DkcmoephGA1n9kgkD+QP/2OoujYyFS?=
 =?us-ascii?Q?y53bEkfGcgcCO2q3aCeb/RkNDDoPaZUQ3v5RYUgcs1CjBUapHKHcsRDMhzUR?=
 =?us-ascii?Q?UuKpH5P2k8SbfMRqmXgI31ia7mtFFHawVTqq6rKQF2HO0tWzDFi0E10SLaCA?=
 =?us-ascii?Q?Py1XyVVJYefZDJpGLQiL5q7H+OyrGVOgQjF6hqbPidf9ywVyd4TkiCvLpjfL?=
 =?us-ascii?Q?fUjmsYHEJSJdChW+2mX2x7VVERZXIMD/I2JW9CKf16n1kuLhBXe6H1TXiCnB?=
 =?us-ascii?Q?7suWlUJPt84Orok95c716f279tT7WWRmFGCX8Mn0xBkENL6XTQJtqGXv9UQF?=
 =?us-ascii?Q?fCS2CArJQrG9WiNLtOQXt7yjKvwyDGffjWZiknJeKsWYGg9OMA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30696a4d-9455-4389-e7ba-08df655da7f8
X-MS-Exchange-CrossTenant-AuthSource: ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 03:41:43.8081
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MEZP300MB640354

KEYCTL_MOVE removes the source link as part of moving a key between
keyrings. keyctl_keyring_unlink() rejects removal of a
KEY_FLAG_KEEP-protected key from a KEY_FLAG_KEEP-protected keyring, but
key_move() is missing this check, so KEYCTL_MOVE can be used to take a
protected key out of a protected keyring.

Enforce the same restriction in key_move() with -EPERM when both the
source keyring and key are protected. Leave same-keyring moves as a
no-op so callers can continue to use KEYCTL_MOVE idempotently. Document
the errno so callers can distinguish the protected removal case.

Check the flags after __key_move_lock() has taken from_keyring->sem.
__key_instantiate_and_link() clears KEY_FLAG_USER_CONSTRUCT before it
sets KEY_FLAG_KEEP on a new key, while holding the semaphore of the
keyring that the key is being linked into. A check made without that
semaphore can run between the two, miss KEY_FLAG_KEEP and let the move
go ahead once the semaphore is released.

Fixes: ed0ac5c7ec37 ("keys: Add a keyctl to move a key between keyrings")
Cc: stable@vger.kernel.org
Signed-off-by: Mingyu Liu <Edwardliu0214@outlook.com>
---
 Documentation/security/keys/core.rst |  1 +
 security/keys/keyctl.c               |  2 ++
 security/keys/keyring.c              | 15 +++++++++++----
 3 files changed, 14 insertions(+), 4 deletions(-)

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
index 5080047ae..26895a52c 100644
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
@@ -1552,6 +1553,12 @@ int key_move(struct key *key,
 	ret = __key_move_lock(from_keyring, to_keyring, &key->index_key);
 	if (ret < 0)
 		goto out;
+
+	ret = -EPERM;
+	if (test_bit(KEY_FLAG_KEEP, &from_keyring->flags) &&
+	    test_bit(KEY_FLAG_KEEP, &key->flags))
+		goto error;
+
 	ret = __key_unlink_begin(from_keyring, key, &from_edit);
 	if (ret < 0)
 		goto error;
-- 
2.43.0

