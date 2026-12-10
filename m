Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918380;
	b=QTZBKgJExoHRBeaGh9F8aSMqYCX30zb1q/Aty8tn4BPjXE2ttVcU48RWmpV/GwOHVHlH
	 j1ypH26K9BbSBWxvC984cguxenGyM4OXRjQJChdT1wJiYC3D/pjAU49rl7rSH7AlvOPi1
	 qJ985psraQXagX12ggtp8nCd8GCe4xEBGFZVi7ZAtE6yc/voceL8eQAIr0bBD7MRI2ilV
	 R9nDtMS9/3fU24rELWFc1GQ77CB6PGf7RS58QrUtFy/Yr9deLLk2Hk4oIhSAVxonZYoN7
	 uUoMmjpigcNlWvVDtGAuFwltO6wg2QJeU43EqkXeiHstZIBzKNeMydpDbbKnAidyE1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=bW/Sq1KANpaeOZhgxCVFEKGDhfhXsxRmNnynY14Smdc=;
	b=m0xLCBVbBs+A/Ut4WmQ9+dF/8hqz/IfFj6iJULXJvlbYJuN6V8dTcXyTf3Va6hBDbEgh
	 W23HLJdVuBbAOuwhYS0zwnbDf46u+p0NfhY1QfGYhWeHkGquvIsznuKm8IXIJM34+hSXH
	 dryc9ISx8VCPP3GV6qn1b2cF7pZLGapkkeS4aiL8kUyyXozfhBmhXo0eg0gDELU8Qq0SV
	 4xO7Hw0mg5Tfm52e9lcoqzPbnuvsyuqK7si+ALCWQcJcN6ZWeMbOSdLZJKaUltEKk7ucm
	 mc4ZdbkzAtvVpXjEl5xLjnaQsHTqxc/FPX4U9VPZYqjrVdiWrNbcfekTozodF6KYFsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="UgCVtu/A";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0BC606A32F
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 15:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UgCVtu/A
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9i2h93484480
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:59:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=bW/Sq1KAN
	paeOZhgxCVFEKGDhfhXsxRmNnynY14Smdc=; b=UgCVtu/AIvCt6Ldz8+pEeKaHx
	FVfGGRoLT4xh8JR91SsHpwvqBWldKWbbUAbHAS+XE7NTXLdrNev8Ks66ITqW6Isy
	pmE2oz80OnWCnH6rRx8/bgNLE3R2ib/T5eGRehzmmTP3zU0d10Xy1I2sq23FFvfx
	O9494ZRO4Z2HQr0Sap3/8Cd8Kol1Azo8cPTr6bahFC8srMIkQYX/4Ae+wMMaWWva
	lGW+z7KuButYDNWCPkSWK+a9Jg0OofI3ZnhEK5kRCNFJ7CBDgF1BZPEZEbXsRttE
	4951K6PkBc2U83tPFKpv4JkU949FllXbVuGogLuiyLbUL6eGDQYqZFGi91vqg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfsq51yue-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:59:38 -0800 (PST)
Received: from twshared51487.51.prn1.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:59:37 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 2CC7C314EE16B; Thu, 10 Dec 2026 07:59:29 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH v2 0/2] keys: Fix restricted request links and finite expiry
Date: Thu, 10 Dec 2026 07:58:50 -0800
Message-ID: <20261210155852.2962043-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX0/AI90yPyxP3
 Az5A6zdJxJz3Qv4FFntDa3EE8BgIX/5AhUqIvNrRNwcY41Vy7Z43B+Z3epSRqhhOQXUcYabJiL1
 SSylkLj8lpT9nc38R5S8uyj1pkA/OkU=
X-Proofpoint-GUID: 7Drj6PiYCcklf-HuljoEyMKTK6pUUnco
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX7cwqOFLl591c
 6WGtmtP5Ipg0hQup77dJfnVKPzU21xLQXoEu4XSPXDywnl5Uo5gm3H7p9jbme/6zWrZUoQ0fVFA
 DB+9nMWEQW8d6CKBs6ExfkebgYKqzQ7W3WingIJcJkrY0ElgsLasIQ9nDrxhras99PAP63bkRZf
 srLgM2UKO3v7Dcrtv9EXyZuST2oz8AdwFIIqDxY9/LPhQ60haA5IAGyEfkxa1PGMGmUCFZ2q8PT
 ESsALp97Ioqr3cjEpyjEEy00WGOIDb0R8K99udRjpEuwGkaFbpqa4WOtVTDwFiOntLJz+izP4j5
 JlEp01mTmbybONTB+2fmDNqdgpxuSEltTDpXCnZLdcFcOzn1jkGeu38GPlzpDThQWjARJnhf2MW
 v7HOM3kNPKU0AnTb+dxOiRb5T0a3K7vgq4l0ZicoNTrx70Sqlyzaz4gr10BkxB5fgza0FYAV4Z4
 g2JWEmVxnoyreU6oFGQ==
X-Authority-Analysis: v=2.4 cv=SZdi5fRu c=1 sm=1 tr=0 ts=6b1acc6a cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=kkcUborcUVj0H7zxAXTl:22 a=VabnemYjAAAA:8 a=sv3Qi_DxXXX9e351XhoA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: 7Drj6PiYCcklf-HuljoEyMKTK6pUUnco
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

This series fixes two key update paths whose effects do not match the
permissions or restrictions applied to ordinary key operations.

REQUEST CONSTRUCTION IGNORES KEYRING RESTRICTIONS

Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7, present since
5ac7eace2d00.
Description: A request-key construction publishes an uninstantiated key i=
n
its destination without applying that keyring's restriction. A write-only
delegate can therefore replace matching protected content in a deny-all r=
ing
with a negative key when the upcall fails. The restriction blocks an ordi=
nary
addition of the same key.
Reproducer: available, sent separately to maintainers.
Conditions: The delegate needs Write on the keyring and its serial. The o=
wner
has restricted that ring. No capability is needed and only CONFIG_KEYS is
required.
Suspected location: security/keys/request_key.c:construct_alloc_key().
Proposed fix: do not pre-link a fresh construction into a restricted ring=
.
After construction, wait for an existing target and link it outside the
construction locks with key_link(), which checks the real payload.
Mitigation: Do not delegate Write on restricted keyrings until the fix is
applied; ring owners can unlink an unexpected negative construction resul=
t.

USER AND LOGON UPDATES CLEAR LIVE FINITE EXPIRY

Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7, present since
1da177e4c3f4.
Description: KEYCTL_UPDATE and the update path in add_key() start with an
infinite preparsed expiry, and user_update() copies it to user and logon =
keys.
A write-only delegate can make an unexpired finite key permanent while di=
rect
KEYCTL_SET_TIMEOUT remains denied because the delegate lacks Setattr.
Reproducer: available, sent separately to maintainers.
Conditions: The delegate needs Write on a known unexpired finite user or =
logon
key. No capability is needed and only CONFIG_KEYS is required.
Suspected location: security/keys/user_defined.c:user_update().
Proposed fix: retain only a positive finite expiry that is still in the f=
uture;
expired keys continue to return to the normal no-expiry state on update.
Mitigation: Do not delegate Write on lifetime-limited user or logon keys =
to
code that must not extend their lifetime; rotate or revoke affected keys.

Changes since v1:
- Defer restricted fresh request links so signature restrictions inspect =
the
  instantiated DER payload instead of returning ENOPKG before the upcall.
- Wait for an already-present construction and link it after both constru=
ction
  locks are dropped, with key state acquire ordering supplied by the wait=
.
- Remove restriction callbacks from user->cons_lock, avoiding the module-=
load
  deadlock identified in review.
- Disclose that add_key() shares the update path and that live finite-key
  behavior has changed since Linux 2.6.12; document the new rule.
- Preserve expiry only while it is finite and unexpired, so add_key() can
  restore an expired key as documented.

Previous series: <20261210013046.3454551-1-jamesburton@meta.com>

James Burton (2):
  keys: Check keyring restrictions for request links
  keys: Preserve active user key expiry across updates

 Documentation/security/keys/core.rst |  4 ++++
 security/keys/request_key.c          | 29 +++++++++++++++++++++++++---
 security/keys/user_defined.c         |  6 +++++-
 3 files changed, 35 insertions(+), 4 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
--=20
2.53.1-Meta


