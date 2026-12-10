Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866259;
	b=lxgpI4JM0Kvg8+30mxjlb30EL27EXM6vVOU9cXA7TsdyzARuPlDWN+U1jSGLDCDATVG7
	 HenuOACvGbbxL7S2dMajMvdK+o0k/WNL0A7YIY/8eWtTVpH+aMr+DAowcieI8/u7zlgqC
	 Ych0nFmmToo/qAJAR4vs3EiaSpkXx0ZRpeVGK7xTc8Vnz8D3IQn/WMxSaTueoTT7OZVuo
	 Zo6mhta5dJa3NJlKbR29r60P0RFM4TRNLVNhqAsh7zhx/VP5TtLpqDgoliWGBw2AGf5A6
	 Iy+MoNLFOnWlPYV59wqxlsFfIItNWlNvRnYyY/rX/YILsXe5RNmNiszC+JZ4vd/cFoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=pukBDRNOO66RCjDVh2rOBsQHgbNYG9UKaWCyfpGhvhA=;
	b=5hdd7tNf3kcR3VZLlv+Jr7eetRMaMufK0UgdHN5XH9BxWn4hgxcIlX0gzAaZ0WrQpywm
	 q9M3WmiLS1fvjX77AUnQqI6QvO6LIdUGJNm08yuLHDUQYlsmKi1M4fOcbJxSGoQ1zwlFj
	 fD5cPNcHSlJe4w8T78NHyH5TJvi+GOAh43iF/zZ54+oAHmcI4+ZiT/EK8qmaiuZlgCNOy
	 +/JTUuyh248YtbRXnbtHgRrgtbzyscMf14jvJqXBhlOwDkYSc66Lql7rkonqJK6CkSQUG
	 OCCBdwH13hDJmq9G6uZ8l3MmN9oIpkmiJKje6c1mjd/A/+xUQJW9g/cUYN3IYVMnHww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FB5WMBKy;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC39D606A31A
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 01:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC39D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FB5WMBKy
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J1Jlo2745113
	for <keyrings@vger.kernel.org>; Wed, 9 Dec 2026 17:30:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=pukBDRNOO66RCjDVh2rOBsQHgbNYG9UKaWCyf
	pGhvhA=; b=FB5WMBKyiKeG5flQOKEc47LcEYWFaTfWposYs3zw0L30seD0S3u/K
	JyYCw4f7SmQeoO44nPHvHN0Jgol5nc77NmLC8KGJSAoGx9nUCNyQ4qyptS8cqnRh
	jIep2PINX4YxbH2iv2EXAIZhhx43gJdLQcNvc/euHW2+f9EZr1Gehb9itLuMBtev
	W6BxOhOS0zakQKQXuZMBax7U3CqmCrv88Z5CDMt12ze6G8reojwJDNg9PHNCTXcF
	gsANPMkBUlY+OyBnfOej+JfvXLeL8nF416J5z6WzcMemz7mPYb2bgGRWphMze760
	b6sbXM/sk/vwN46Y7zJVhwmWs3p2SE3WQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jeu4311up-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Wed, 09 Dec 2026 17:30:58 -0800 (PST)
Received: from twshared109544.02.prn6.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:30:55 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id EAEB131229900; Wed,  9 Dec 2026 17:30:52 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH 1/2] keys: Check keyring restrictions for request links
Date: Wed, 9 Dec 2026 17:30:45 -0800
Message-ID: <20261210013046.3454551-2-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210013046.3454551-1-jamesburton@meta.com>
References: <20261210013046.3454551-1-jamesburton@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX/arTjSZUyi+5
 vh99i+CwLvnacAJBmblcc5LiRn+VC8lb+sp4AKTibxB8lcQrM6KV8P4/1D7vW6JKbpLkSCYE4C9
 2qymBnlCDKbpT7Ug05kRbRJ2BF+Lz63O1fN4ego8oo1NKzV4DbsZzzqAH+iQMnpF+wj6uTVO5X8
 aYbsYZ/D/YAMzjTBAaHRXF3xtfM7Xd/f9TsfEPFEfdsV7l57f1z1bQBVHQagPSZIqt208YutwuM
 gymp64s8nqaMl/B6XOxQXkFAeu8MElT2LbEQTkOUB3k0PTwinFPiSt2gueKapGs+Ytnas3WArTa
 cLZXZc70PVQtyAeAw+Rl0tfLxp9w7wIyUxfrsXNfjus31kil3NtuCAGlVbWKoFp8724noJnGiyZ
 bWnYyCv1tCpf85J0QVZLe7k0axN7vjfnHHSORNlVE4DXoP7NMmG8QiZOD3Jo8l3xaqh8muHAAc/
 xmDugqtKt593+7sfnyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfXwVnKc6JsNID1
 o1ocztvulQ3Qo2L4w5QXZ7bPYfsawKsTpdluVwtSQ2fxIrjAj+bjQGmy2Od8/59OvKuY8x8fSgM
 oX4vs1YIZ9XkiSz0DqeygS40MymwPe0=
X-Authority-Analysis: v=2.4 cv=Ta4DJhQh c=1 sm=1 tr=0 ts=6b1a00d2 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VabnemYjAAAA:8 a=nYhgXDc9Ru5a0wM7yVAA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: t93fWQpG8grHKmPAjK659E3kwMiS72Y2
X-Proofpoint-GUID: t93fWQpG8grHKmPAjK659E3kwMiS72Y2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

A request-key construction links its target into the destination keyring
before the upcall runs.  Unlike other link paths, construct_alloc_key()
does not apply the destination restriction.  A failed upcall can therefor=
e
leave a negative key in a ring with a deny-all restriction.

The construction link predates restricted keyrings.  Commit 5ac7eace2d00
("KEYS: Add a facility to restrict new links into a keyring") added check=
s
to the other link paths but did not cover construct_alloc_key().

Reproducing this with a protected key in a deny-all ring showed that a
write-only requester replaced the protected link with a negative result.
Check the restriction under the keyring semaphore before publishing eithe=
r
a fresh construction key or a duplicate found during the construction
lookup.  A refusal now returns the restriction error without starting the
upcall.

Fixes: 5ac7eace2d00 ("KEYS: Add a facility to restrict new links into a k=
eyring")
Signed-off-by: James Burton <jamesburton@meta.com>
---
 security/keys/internal.h    |  1 +
 security/keys/keyring.c     |  2 +-
 security/keys/request_key.c | 10 ++++++++--
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/security/keys/internal.h b/security/keys/internal.h
index 73d71de274c2..f24365daf424 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -101,6 +101,7 @@ extern int __key_move_lock(struct key *l_keyring, str=
uct key *u_keyring,
 extern int __key_link_begin(struct key *keyring,
 			    const struct keyring_index_key *index_key,
 			    struct assoc_array_edit **_edit);
+extern int __key_link_check_restriction(struct key *keyring, struct key =
*key);
 extern int __key_link_check_live_key(struct key *keyring, struct key *ke=
y);
 extern void __key_link(struct key *keyring, struct key *key,
 		       struct assoc_array_edit **_edit);
diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 357f56360810..589f16b9d934 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -1425,7 +1425,7 @@ void __key_link_end(struct key *keyring,
 /*
  * Check addition of keys to restricted keyrings.
  */
-static int __key_link_check_restriction(struct key *keyring, struct key =
*key)
+int __key_link_check_restriction(struct key *keyring, struct key *key)
 {
 	if (!keyring->restrict_link || !keyring->restrict_link->check)
 		return 0;
diff --git a/security/keys/request_key.c b/security/keys/request_key.c
index 22cd66a44da5..46e25cd402b3 100644
--- a/security/keys/request_key.c
+++ b/security/keys/request_key.c
@@ -428,7 +428,11 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed;
-		__key_link(dest_keyring, key, &edit);
+		ret =3D __key_link_check_restriction(dest_keyring, key);
+		if (ret =3D=3D 0)
+			__key_link(dest_keyring, key, &edit);
+		if (ret < 0)
+			goto link_alloc_failed;
 	}
=20
 	mutex_unlock(&key_construction_mutex);
@@ -449,7 +453,9 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed_unlocked;
-		ret =3D __key_link_check_live_key(dest_keyring, key);
+		ret =3D __key_link_check_restriction(dest_keyring, key);
+		if (ret =3D=3D 0)
+			ret =3D __key_link_check_live_key(dest_keyring, key);
 		if (ret =3D=3D 0)
 			__key_link(dest_keyring, key, &edit);
 		__key_link_end(dest_keyring, &key->index_key, edit);
--=20
2.53.1-Meta


