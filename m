Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866256;
	b=z+yL2wfqRtr/navAW7Sr40pmQp7mcRSvMh+WngM4fQZ1IQpukZd4a2yQ3blSH4IoORBO
	 yF2vL217I/zWHnMFekDGRSN0UMDYJuXio8pf3bO0D9yPDG1Zb6hWor1f0lVKk9bPPsNEi
	 /tTwBuSKtn/iGWT9SDbXbwtqA7FHKI1+z09b5Cmv3O4j1W5jxxSSekrtYa3Ugu1jguhZu
	 idXjCmfwz+QRv4vq3q0qqOrtEsidn/GMo6ig1pCTiz0YgTUjC8iR5Eo/GPDJMQbZfNM5k
	 jvwuj+KNmiHXVZd03nTDF5reutuQhUNRnfq2ekDOkg049wvqy0aD6p6LKI+zkfroTjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=1dd2i6UiW7cxgG8m8oeuns8ljluJbz5WnCyPN9YG+Lk=;
	b=xl/3MXzmuR1mf+m0+kaF1Zj9CtqRlGfLuao7+/L5LxIsW89CKSvJNOasTnbifT1Dc4mr
	 /O40uVYZy2edrgqxfD1rzR8M3Bbn9UeSaIS1U/RlIIXrYLG6BPi6Q99VPR5jsX1yHIJJU
	 4jY07ZVFtF0KvxS+63WyICGa72FMMw3wEFuIIIjCHrfPolrR1H+XEBSv0CSjsm0TtpiQ4
	 AdKyPFr6c7mu3b13RYh3IyHaSe4WDep0sA4eZh43Aics9BwHad5quv5ZeoBVerN2J7Dx4
	 7YEl2p1smCaZT51UUXJJUFnX3RgPHr6yN8KrcQZ/fc4eHKZ1lF4dqU5gOPPCy+gR+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="ne99a/+V";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A3E606A32E
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 01:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A3E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ne99a/+V
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J1OoH2579228
	for <keyrings@vger.kernel.org>; Wed, 9 Dec 2026 17:30:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=1dd2i6UiW
	7cxgG8m8oeuns8ljluJbz5WnCyPN9YG+Lk=; b=ne99a/+Vksfa9yEdHzpb6yZ7b
	hF7sFjne6t+OVZaNcvsj0miLYNosK7sHqiY1fAgLPdJyjyg/xoe3EY2pYkGBOJoa
	x0MF+hKCEOqaHPmDWAuc3TNLlKfWS1R26Im5QOY8Lj/KJwBWSPJkZIzbdo+BLz8Q
	y5rzBT//QZpak/M6c0pyoEg/aOapyLdhdZrIhnUgDR8Ze6eF8FWpMSWUyqJdGSVa
	2BFfS2GU4/rMiJI4AZzY4uV9TM6AQxR31Ev12cGlWcZms4dFnupcqR6wY/0Lwj9m
	9RG7yX8YxhcsUGNx39W05e2bn4QDP/s1hSaq6ySVJk00VkCxW4GCJcDLalBMQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jemf65apx-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Wed, 09 Dec 2026 17:30:55 -0800 (PST)
Received: from twshared26121.54.prn1.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:30:54 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 78B8431229896; Wed,  9 Dec 2026 17:30:51 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH 0/2] keys: apply keyring restrictions to request links; preserve user key expiry on update
Date: Wed, 9 Dec 2026 17:30:44 -0800
Message-ID: <20261210013046.3454551-1-jamesburton@meta.com>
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
X-Proofpoint-ORIG-GUID: iN0ZXmIyo7c1B0LGIWxyxQr260Wu6rPK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX78AZM+lAy6IS
 2fBpCWJ9fqXD0ax6uP/hjnh9m6rZ7hneV86mEAp4m8fbcDEcmtRgMhpNw7NODAARmhnSlSAnwcB
 zcSSkiR5/bV1m6RxyxBZN5uK9/2foHn97zmtUdsfbKnY42RnOQH9jY99ZRx13w77OZsuYyq98Qj
 DuQrrFZe/cjkbBBACgdzD2AdIPv/qjHpPGfeQfb9FoYybcUPttDOlbkEtm+fG/nC4pQB2nwnHd1
 VxZ7Ez/Kj7iW/8i6kAwhj37pKX68TwsuzSdGoRup2e7GyiLSsZRryV2K1mk/CMaZjAu63nYMAbP
 73fVsIuz9ppDRoAIyb5WI9XyBC5076E2sAogTwPJQXycV7FonIxthGLkDebN+5tCb7YWQElB9tX
 j2ipqnnT9vICPpE0/43vJ+551cZEaTLGLEyrsaVa3AsjOhfz4ZaOzsWOY6JCLHRZPMP/k6oFQdN
 O2TwNyUMeNE93NzpzSw==
X-Proofpoint-GUID: iN0ZXmIyo7c1B0LGIWxyxQr260Wu6rPK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX7FPQ9QfvlDBM
 h1C4iN0Iku+PDufp+UchyAAamwcNqpBpWu+uefUildSc3Bmq5Ysggfp+0el8Hc7Ytr6LAxM4STu
 1EI4inik0c63tiCtna2l0BzTurRLWQQ=
X-Authority-Analysis: v=2.4 cv=ausnmiZV c=1 sm=1 tr=0 ts=6b1a00cf cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=hNxiI4OvvDQDUYbnC9EA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Two small fixes in the keys subsystem, found by reading security/keys aga=
inst
the current tree and confirmed with user-space reproducers (sent to the
maintainers separately, not to the lists). Neither needs a capability; bo=
th
need Write on a key object the caller does not own, so they are
authorization-boundary fixes inside the keyring sharing model rather than
privilege escalation.

REQUEST CONSTRUCTION IGNORES KEYRING RESTRICTIONS
Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7,
present since 5ac7eace2d00.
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
Proposed fix: the separate request-link patch checks the restriction unde=
r
the keyring semaphore before publishing either a new or duplicate key.
Mitigation: Do not delegate Write on restricted keyrings until the fix is
applied; ring owners can unlink an unexpected negative construction resul=
t.

USER AND LOGON UPDATES CLEAR FINITE EXPIRY
Affected version: b83b037f934ea2bca81cc159e11e6814bb435ac7,
present since 1da177e4c3f4.
Description: KEYCTL_UPDATE starts with an infinite preparsed expiry and
user_update() copies it to user and logon keys. A write-only delegate can=
 make
a finite key permanent while direct KEYCTL_SET_TIMEOUT remains denied bec=
ause
the delegate lacks Setattr.
Reproducer: available, sent separately to maintainers.
Conditions: The delegate needs Write on a known finite user or logon key.
The update must precede expiry. No capability is needed and only CONFIG_K=
EYS
is required.
Suspected location: security/keys/user_defined.c:user_update().
Proposed fix: the separate expiry patch retains a positive key's expiry w=
hen
the preparse operation did not supply a finite replacement.
Mitigation: Do not delegate Write on lifetime-limited user or logon keys =
to
code that must not extend their lifetime; rotate or revoke affected keys.

James Burton (2):
  keys: Check keyring restrictions for request links
  keys: Preserve user key expiry across updates

 security/keys/internal.h     |  1 +
 security/keys/keyring.c      |  2 +-
 security/keys/request_key.c  | 10 ++++++++--
 security/keys/user_defined.c |  8 ++++++--
 4 files changed, 16 insertions(+), 5 deletions(-)

--=20
2.53.1


