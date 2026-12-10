Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918379;
	b=WltsF+U+5QoMUnowwRVwpmXwI/1IONzEju4k+vEcrUG94Yoq9d5BlgshXXsVOL8Z/ZuP
	 v/a+X6jNc3CaicK7Ito93nCLw+EA/+NXmPd2L7LUxXJ5WCqTbNVm53BW+HACqJif45NaQ
	 hUCDKLmjwhJd9a+GktLXmSUBMmo7M9OxWodA/lcoPEAbyeuzrhhjOVBTE+nAnIvVFMQdY
	 8HkpIirbpHsaq3EhnfZ4ifndIwYTh1UUyKQ3MWLfprEMSuj95AlAgV0LsLzmy6ysVkV2s
	 wWy/0yoFETq8z6uUbpKezCuog444bAFHvH+ZCi+5vHXxyheK6UX06tPRZTP9m3j6lJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=HM4AQEKzH5K+8OKc65ykIo2aeNR0MLiL4aQNcnqZZv0=;
	b=i8MDbmG77YFIzKgBLE1dqi71XhdPTnjbsyxiu5eklZ7HAC602VMuA0rvZOW4Dhu8KA0m
	 vbmuo9uaD6hAzxRs+LoTUQKlzwQ2Zg3QsyuiMU9dmz0gFTd0VqOloTl5djnT0cfP48Or3
	 zuzFGkDhr0RnGGk6oB/3hpexAFgLfalVrB1361lRYHjvSRIIdHvb/HQVapBkbjGdjU3/B
	 W07gMW/P0DhtJl3xASCg1XAzGMrzwTHl+f6Ab7P/NM3uNor25gFEszKBsAs5eA2fTokGD
	 3v32Vhywhco5+lci6yjuZo2qCh4fUyoAmfXhqaJ+obvgCNioKbSCqpG3fDmnDOCfJaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=F4gyZq1h;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3F9606A327
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 15:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=F4gyZq1h
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7rOEc4179357
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:59:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=HM4AQEKzH5K+8OKc65ykIo2aeNR0MLiL4aQNc
	nqZZv0=; b=F4gyZq1hmJS2Xqzk/kubn+s4//qXLZBNWnZgo6fj9EKuiiRgRF/eY
	6yJ4YbcKKMpdoDc4hRKR6isi92E9WmzFuNg3Ge+AgqRjJlqnRRwHtrxgd8H+wiOA
	cIe3LWoCJl1NTT98rwE6g9V8rWH8rAjXC8/EltxH010N3WnOhldIgWXPb546CezJ
	DUHirBYDw32jVRhP09MVoEWWiW835sTEU2GktuTq+yZGM1ZUah5bgj6ts7XBrjdM
	ZjiLP1JR5GmXT5y35e+CCprIUZy13lpkK6hvvBtgiWx3Fq4A5Q89lGcH1kDj1V0P
	7vgFK2mRnJhxPwQZfWmhMP2mGt+tngkMg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfr372e99-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 07:59:37 -0800 (PST)
Received: from twshared3824.54.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 15:59:36 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 13DAB314EE28E; Thu, 10 Dec 2026 07:59:36 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>
Subject: [PATCH v2 2/2] keys: Preserve active user key expiry across updates
Date: Thu, 10 Dec 2026 07:58:52 -0800
Message-ID: <20261210155852.2962043-3-jamesburton@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX9vKZEofVhp2l
 G/V9Lz4QOeGUSkDxwKyB8AdzuUW0yCs2SKoLxVmBFAXl9/tRo3JCHGxRVngGRnTqkxSkZ2j/6g2
 7XgKlYzmkZ/4WvZ5mUzc9xPb2nAi+q4nklR3P9OtFbKzDzyFYtE3oIb79uyTVl2Gbsjhs94N+q6
 AVuiwdFAvI0V5h7nAQ7KDIvHt9EBNJMQBw2rtDbJRUTYldMesVxgGQeml2STUDry1fZgfVHuKLb
 Wj7x9vxCLlN0lUNWmYGF7+/GWBaqNNfQ9Xm/kmm2vgahv4czUT0pIYVv7DUCSlYEOprHeb5O4Ot
 7p7puSYxeEiQOZioMuA/ILrVk9xgMhOxg5OkfJBr3DvykVKnkum9JXyeWqJ3mFpurIbSWwYup/S
 g60kxZTcsVLrcEoXdoBbc4r4vxvD51vQ19dkbI5F+tCNqdv0L7R2ZzUVGj1lf2vymy47OId95xA
 SMoIJ0OANDmwnHcykwA==
X-Proofpoint-GUID: og1N-vrpuBf_vrBhVYe-ZtAYS3X0QZrE
X-Proofpoint-ORIG-GUID: og1N-vrpuBf_vrBhVYe-ZtAYS3X0QZrE
X-Authority-Analysis: v=2.4 cv=f5bdl+yM c=1 sm=1 tr=0 ts=6b1acc69 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=wpfVPzegXHpEFt3DAXn9:22 a=VabnemYjAAAA:8 a=XaFBwdKCzhbRjWYpU04A:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfXwDehv2CaJWoz
 5eB5tGDX6xe7Bj/ebwv36wy3ItGqrZ9GH87eqigLQZa/k+8VZ5NVfjcktUDEXW8OWpm+ltoHZWy
 xvlWbbFIAvD8IST5boXq97UVeVGzfsg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

KEYCTL_UPDATE initializes a preparsed expiry to TIME64_MAX.
user_update() applies it with the payload, so updating a finite user or
logon key also makes it permanent. Content Write and Setattr are separate
permissions. add_key() reaches the same update method when it finds a
matching key in the destination.

This changes behavior present since Linux 2.6.12 for live finite keys.
Retain their deadline so a holder of Write permission cannot extend the
lifetime chosen by a holder of Setattr permission.

Preserve only a positive finite expiry that is still in the future.
Applying the normal preparsed no-expiry value to an expired or
non-positive key keeps the documented behavior in which an expired or
negative key can be updated back to a normal state.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Burton <jamesburton@meta.com>
---
v2:
- Preserve only an unexpired finite expiry; let expired keys return to th=
e
  normal no-expiry state.
- Disclose the add_key() path and long-standing behavior change, and docu=
ment
  the rule in core.rst.

 Documentation/security/keys/core.rst | 4 ++++
 security/keys/user_defined.c         | 6 +++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/securit=
y/keys/core.rst
index a60b2f725a0b..0d27830e8176 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -502,6 +502,10 @@ The keyctl syscall functions are:
      The payload is of length plen, and may be absent or empty as for
      add_key().
=20
+     Updating an unexpired user or logon key through this operation or
+     add_key() retains its finite expiry, while updating after expiry re=
stores
+     the key without an expiry.
+
=20
   *  Revoke a key::
=20
diff --git a/security/keys/user_defined.c b/security/keys/user_defined.c
index 6f88b507f927..5c26c49b29d3 100644
--- a/security/keys/user_defined.c
+++ b/security/keys/user_defined.c
@@ -109,7 +109,11 @@ int user_update(struct key *key, struct key_preparse=
d_payload *prep)
 		return ret;
=20
 	/* attach the new data, displacing the old */
-	key->expiry =3D prep->expiry;
+	if (!key_is_positive(key) ||
+	    prep->expiry !=3D TIME64_MAX ||
+	    key->expiry =3D=3D TIME64_MAX ||
+	    key->expiry <=3D ktime_get_real_seconds())
+		key->expiry =3D prep->expiry;
 	if (key_is_positive(key))
 		zap =3D dereference_key_locked(key);
 	rcu_assign_keypointer(key, prep->payload.data[0]);
--=20
2.53.1-Meta


