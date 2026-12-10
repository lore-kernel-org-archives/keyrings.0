Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918379;
	b=B9vUg95DuHKTkmCUGFVZQYO/wNpUVR2WNe2KSeQPG/gA2fQoQ6EM7C3Hg/qfMAP9/9ba
	 ECl1BjkrUHFPVMIEJgTkLV9CMeekMavI1J14dJFnr1hHjSXGExez7aXBECdh8k4d6Rre7
	 EYNolPmrwabejqREuH00oMoLT17GsAjQMX69swyXqyx51pEeYkgp5GqLrNB2U/d4QF+e/
	 8SDGtXXmn3fJABs7huvcS4rLs1fJ26PZycGnERtCiGGvq7IHC8NX2W8CpN1GUkT+5nFZF
	 wJQx5yxw51TO3usBwCKx6DuL0ewh9u9+UUZ9rGIBJkS9gwCqXW7rwB1o/u0PrqvrBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=7+9YGJCpEw6ioKLyTLgzNdWDk5CM9KqkviIEaU3PM9M=;
	b=T92bsx9tB6U6MQhxfGhph/7lXORZaqxw/rFEmYtjBh+SHpDGMC476bd37QbEKdH8iy7V
	 YzWSvpMxVSEtKD4weMPpswSWdHhRMYeaETzbAaveaVUxmsDaNIfHaRRFAPGTy8MDbHWUD
	 kXUzkJ89NIoEM8PzLGhGhG3nVgIERc0FcIOf9N8XWF80G956P3lph9F9N1BIjBA4QKNsc
	 oToC+34dJNdXEialto5hhJF8Tpcm5ZwGanU/Xx4Rs0gHvvQBvztCgVCtEuRxm9UbgQYn2
	 0Z8+kfc04jV1jHIY1TT9l9HpbSLhlqwiBWTql6QYr2toDUgNmcTbZq6CNNzRJjdlGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ak4nY22I;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C1D606A325
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 15:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C1D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ak4nY22I
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA46u201020552
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:59:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=7+9YGJCpEw6ioKLyTLgzNdWDk5CM9KqkviIEa
	U3PM9M=; b=Ak4nY22IVu6wFXdnXSXE91kOBZDG99ofB0gxqh5hXTvkADklgaL7q
	UXPVsXKOQWjZ9p1A8I6zfeLL96uHQoTQCD8Z1ubQgF7hl13bZWo+V7pW9hefY/9Y
	AHIc/eceZk0mO0I/Q3onN+JmllKlx1zKMRgcm7TYbmjbCN+jF+Rr2gdp7blUhEwM
	bZ7oyMyF9aEse4YCly8WQXcTmk4rUT1N6N/PmLNHBFfj+4Sl+Ui+P7iJxrGuwLtV
	8iP6xgc8xSzpEx2v3AuMCdzLwxOextcl897M6Ne8p9dwkdpqlsLsD4HfI+3P04k6
	SxUsv57Le84GQkR9qP6h58P6/dUAt1+hg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfmdsked6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:59:38 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:59:36 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id DECA5314EE1B1; Thu, 10 Dec 2026 07:59:30 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH v2 1/2] keys: Check keyring restrictions for request links
Date: Thu, 10 Dec 2026 07:58:51 -0800
Message-ID: <20261210155852.2962043-2-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261210155852.2962043-1-jamesburton@meta.com>
References: <20261210155852.2962043-1-jamesburton@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX8zapNAcEDiLa
 KJ/CJHgbcgrcvCgxkoIfh3Fn6So+Mf68UTJVZvwPVVP20pV5If4zdsU9ziXh4556yzQzLNdSYWj
 DRB4G2zzyAvUy/ziA2bvSUHA07/LwN0=
X-Proofpoint-GUID: wUkc3bQpwPlFMHqJyDHbDvy7vqVVetZy
X-Authority-Analysis: v=2.4 cv=RNkmjIi+ c=1 sm=1 tr=0 ts=6b1acc6a cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VabnemYjAAAA:8 a=-7d0ozPQIOLfakC5pWkA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX3wXFJQfhcU5Q
 O92Ni4VqseX5uDMGNxvBVf2zsVRo9XG4lOr4FNMl3nzFTaEFaX/Re5/6Rg16J8Qv8Ek5nSdcUXv
 PPqsHm3fy+lp8boirztNZHZ8Wfx0gFYHGlcoEZQdHoYwsp+iK97UHi5d8DhXbzCiKceqZNm6Sj2
 pIjrFHEbQRXwO6Q0RpZyQKIGEE8rKXnUqZqikw+ELr5i6FxNqlJwc0Jwlpn9AJiLavfNWpwc+4Z
 y4se7wwEOi91ewAIuhWudwi9qbdFHjxGKoN+fReOH0zgJF9zX2dgWZTyDr9osCmeQynOqhdhyVl
 aJ5Vw0rCbstTd4DumoKuO29gTHRibaWo5Imh5Ps3dZRoR6bGtsPmY1/Lim2yQuCZoSqRFEK5Wv/
 Mr5l/UerPN+aD7DzfFbV66FLBDC9/3Tmv5g9/LujwEN9lKcp3qL/UMDNWBw0S0a4LyEcH/hDubl
 7m4RngIdERaG43pQu9A==
X-Proofpoint-ORIG-GUID: wUkc3bQpwPlFMHqJyDHbDvy7vqVVetZy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

A request-key construction links its target into the destination keyring
before the upcall runs. Unlike other link paths, construct_alloc_key() do=
es
not apply the destination restriction. A failed upcall can therefore
replace matching protected content with a negative key in a restricted
keyring.

The construction link predates restricted keyrings. Commit 5ac7eace2d00
("KEYS: Add a facility to restrict new links into a keyring") added check=
s
to the other link paths but did not cover this case.

Do not pre-link a new construction target when the destination is
restricted. The instantiation and rejection paths then check the real
payload before linking. If another request already created the target,
drop the construction locks and wait for it before calling key_link(),
which checks the restriction under only the keyring semaphore. Apply the
same ordering when the initial search finds a key still under constructio=
n.

Fixes: 5ac7eace2d00 ("KEYS: Add a facility to restrict new links into a k=
eyring")
Signed-off-by: James Burton <jamesburton@meta.com>
---
v2:
- Defer restricted fresh links to instantiation, so restriction callbacks
  receive a real payload and a failed upcall leaves no negative link.
- Drop both construction locks, wait for an existing construction, and us=
e
  key_link(); apply that ordering to the initial in-progress search too.
- Keep unrestricted pre-linking unchanged and drop the internal helper
  export.

 security/keys/request_key.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/security/keys/request_key.c b/security/keys/request_key.c
index 22cd66a44da5..3e3c4e79ca1d 100644
--- a/security/keys/request_key.c
+++ b/security/keys/request_key.c
@@ -376,6 +376,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	struct key *key;
 	key_perm_t perm;
 	key_ref_t key_ref;
+	bool link_on_instantiation =3D false;
 	int ret;
=20
 	kenter("%s,%s,,,",
@@ -404,6 +405,10 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
 		ret =3D __key_link_lock(dest_keyring, &key->index_key);
 		if (ret < 0)
 			goto link_lock_failed;
+		if (dest_keyring->restrict_link) {
+			link_on_instantiation =3D true;
+			__key_link_end(dest_keyring, &key->index_key, NULL);
+		}
 	}
=20
 	/*
@@ -424,7 +429,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	if (!IS_ERR(key_ref))
 		goto key_already_present;
=20
-	if (dest_keyring) {
+	if (dest_keyring && !link_on_instantiation) {
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed;
@@ -432,7 +437,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	}
=20
 	mutex_unlock(&key_construction_mutex);
-	if (dest_keyring)
+	if (dest_keyring && !link_on_instantiation)
 		__key_link_end(dest_keyring, &key->index_key, edit);
 	mutex_unlock(&user->cons_lock);
 	*_key =3D key;
@@ -445,7 +450,7 @@ static int construct_alloc_key(struct keyring_search_=
context *ctx,
 	key_put(key);
 	mutex_unlock(&key_construction_mutex);
 	key =3D key_ref_to_ptr(key_ref);
-	if (dest_keyring) {
+	if (dest_keyring && !link_on_instantiation) {
 		ret =3D __key_link_begin(dest_keyring, &key->index_key, &edit);
 		if (ret < 0)
 			goto link_alloc_failed_unlocked;
@@ -457,6 +462,16 @@ static int construct_alloc_key(struct keyring_search=
_context *ctx,
 			goto link_check_failed;
 	}
 	mutex_unlock(&user->cons_lock);
+	if (link_on_instantiation) {
+		ret =3D wait_for_key_construction(key, false);
+		if (ret =3D=3D 0)
+			ret =3D key_link(dest_keyring, key);
+		if (ret < 0) {
+			key_put(key);
+			kleave(" =3D %d [linkcheck]", ret);
+			return ret;
+		}
+	}
 	*_key =3D key;
 	kleave(" =3D -EINPROGRESS [%d]", key_serial(key));
 	return -EINPROGRESS;
@@ -636,6 +651,14 @@ struct key *request_key_and_link(struct key_type *ty=
pe,
=20
 		key =3D key_ref_to_ptr(key_ref);
 		if (dest_keyring) {
+			if (READ_ONCE(dest_keyring->restrict_link)) {
+				ret =3D wait_for_key_construction(key, false);
+				if (ret < 0) {
+					key_put(key);
+					key =3D ERR_PTR(ret);
+					goto error_free;
+				}
+			}
 			ret =3D key_link(dest_keyring, key);
 			if (ret < 0) {
 				key_put(key);
--=20
2.53.1-Meta


