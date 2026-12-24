Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128707;
	b=nD2KKIESvb9wqct0duQ6g3GUc/ZWHFjUONOXia2uBqTfYr0/WmVlj95ye1gB/i+G3DLR
	 +ozHZV5NAQ7toQ19mBqASXc+71eon5ToSTtPe74gzpjGrlogdKjpiZm4GjJS5e6rjd3so
	 NYYomU/hEkt6xZjN+lz++Y4qhC0Ejqc2ywHriMubJ7zAbzWhmYIPt47zXlbj1KKUACSKq
	 2p7l0+XPDDe2xD85NhUcQstI4VRARHIab1RLUb1GAwCmC2cGCDOhNina0r3EkcZSrnsw7
	 qy1yZNohcir/GwaQFp2WpQWmgirjvT82f2KGD5njaETMQQ85kIiFNFtinYYalR+sAWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128707;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=O99wBKJMb7JfVpddVpQb4GI48jcb6k31oQWCxqUqA2Q=;
	b=QoZcyVVC+PNXb0vEztoz0zz0QYJtud5DjO/ANImtgJQp2saf4MCbcqdfpoXbo9wDK3a0
	 +Mh9h5wnkG6lCuGx/gDLoje+1xTlrL0SY2axESg1Q/r/1Eh5IYrIXLLhkXmAxSDKvo9Kq
	 fNTdcF1jn0leVfkChoaWpX7MoZgOO2YnCrAGm36NnQjHDpCrI1Jod+mZIR9dyj6ETpPQv
	 vTMrDiooJ1vncv0lUnFWXePUw7i55hC+O3JCGcX73hH1CDm+fg/Tu0jdwkMEfLV3qEwJn
	 WzJYhQbf6MdjG0hJzhgDSHQd9vNzCg1/BVKAYLUMsNDnO/tlRHuPsw+1wMq6PJRF3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RBStWbrM;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DDE606A31F;
	Thu, 24 Dec 2026 16:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RBStWbrM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798128704; x=1798387904;
	bh=O99wBKJMb7JfVpddVpQb4GI48jcb6k31oQWCxqUqA2Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RBStWbrMtm/c2FfOABJWzOS6E9CsmPuOeXgRAbZ3gwNp+ZI/M4OI5KPnqvcOl/Bcm
	 zu0QZRqGx8Ch6BFbEyd3RU19GClPnl2HEHoJEqZnAHMxuMXpJ2QqXjHoF4+DQ7Gosu
	 yVrpz63gRfODfvnNrMD89Zp2PSxWurwPDmx+ERCR552h22GRxz3jqo7o/i1F14z5b3
	 v3Fczd9RDYBlWqWRBDf69rKSxMJqcZlLpxbCYLlWZpwrnyO4ExegyE6G/571qzUzi4
	 34RzSz2TdRuPUSF0p7YyLdJXJqu2GYoMrRPixbFbQ0MW2/0AnobDi/Plo5sO8ie60f
	 fnePFSfBY1bFA==
Date: Thu, 24 Dec 2026 16:11:35 +0000
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, David Howells <dhowells@redhat.com>, Eric Snowberg <eric.snowberg@oracle.com>, keyrings@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Message-ID: <20261224161103.3154473-2-rc4d5a@protonmail.com>
In-Reply-To: <20261224161103.3154473-1-rc4d5a@protonmail.com>
References: <20261224161103.3154473-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 847f129d79448cfa45f7b78a6e64e8d96d72a1af
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ima_collect_modsig() asks pkcs7_get_digest() for the digest of the
signed content but ignores its return code.  The return code is -EINVAL
for an ML-DSA modsig without authenticatedAttrs -- the content is signed
directly and no intermediate digest exists -- and -EBADMSG for
multi-signer messages.  modsig->digest stays NULL.

ima_check_blacklist() then calls is_binary_blacklisted(NULL, 0), which
builds the key description "bin:"; no blacklist entry can match it.
Hash-based revocation therefore fails open for ML-DSA modsigns: a module
whose payload hash is on the system blacklist still passes the blacklist
check, and no blacklisted-hash measurement entry can be produced.
Appraisal and signature verification themselves are unaffected.

Fix by hashing the detached payload directly with IMA's configured
hash algorithm when pkcs7_get_digest() fails.  ima_collect_modsig() has
already stripped the appended signature, so the buffer it holds is
exactly the data the blacklist entries cover, provisioned under the
same algorithm.  Modsigns that provide a digest are checked exactly as
before.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digestio=
n it wants itself")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v2:
 - The v1 fallback hashed iint->ima_hash, which covers the whole signed
   file rather than the payload the blacklist entries store, may be a
   compressed-module or fs-verity digest from an earlier collection, and
   wrote to hash_algo without ever reading it.  Compute the digest in
   ima_collect_modsig() instead, from the detached payload bytes it
   already holds.  (Sashiko's automated review.)

Verified dynamically in QEMU with an IMA-enabled kernel
(CONFIG_IMA_APPRAISE_MODSIG=3Dy, ima_hash=3Dsha256), a detached ML-DSA-65
modsig without authenticatedAttrs, and the payload's sha256 compiled
into the system blacklist.  finit_module() of the modsigned file is
denied at the blacklist check, and a blacklisted-hash entry carrying
the payload digest appears in the measurement list.  The same file with
a modified payload passes the blacklist check and fails later at
signature verification.  Repeating the same test on a pre-fix build of
the same tree: is_binary_blacklisted() ran over no digest, the
blacklisted module was denied only later at signature verification, and
no blacklisted-hash entry was produced.

AI Disclosure: An AI assistant was used to assist with the analysis
and testing. I have verified the issue, the fix, and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 security/integrity/ima/ima_modsig.c | 21 ++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git i/security/integrity/ima/ima_modsig.c w/security/integrity/ima/i=
ma_modsig.c
index e640a9a53508..fdc240986ff6 100644
--- i/security/integrity/ima/ima_modsig.c
+++ w/security/integrity/ima/ima_modsig.c
@@ -23,6 +23,7 @@ struct modsig {
 =09/* This digest will go in the 'd-modsig' field of the IMA template. */
 =09const u8 *digest;
 =09u32 digest_size;
+=09u8 payload_digest[IMA_MAX_DIGEST_SIZE];
=20
 =09/*
 =09 * This is what will go to the measurement list if the template require=
s
@@ -118,6 +119,26 @@ bool ima_collect_modsig(struct modsig *modsig, const v=
oid *buf, loff_t size)
 =09/* Ask the PKCS7 code to calculate the file hash. */
 =09rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 =09=09=09      &modsig->digest_size, &modsig->hash_algo);
+=09if (rc) {
+=09=09/*
+=09=09 * No content digest exists for ML-DSA without
+=09=09 * authenticatedAttrs or for multi-signer messages; hash
+=09=09 * the detached payload instead.
+=09=09 */
+=09=09struct ima_max_digest_data hash;
+=09=09struct ima_digest_data *hash_hdr =3D container_of(&hash.hdr,
+=09=09=09=09=09=09struct ima_digest_data, hdr);
+
+=09=09hash.hdr.algo =3D ima_hash_algo;
+=09=09hash.hdr.length =3D hash_digest_size[ima_hash_algo];
+=09=09if (ima_calc_buffer_hash(buf, size, hash_hdr))
+=09=09=09return true;
+=09=09modsig->hash_algo =3D hash_hdr->algo;
+=09=09modsig->digest_size =3D hash_hdr->length;
+=09=09memcpy(modsig->payload_digest, hash_hdr->digest,
+=09=09       hash_hdr->length);
+=09=09modsig->digest =3D modsig->payload_digest;
+=09}
=20
 =09return true;
 }
--=20
2.51.2

