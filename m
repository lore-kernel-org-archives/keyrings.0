Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128693;
	b=lwFIW+4da1BwZvKdaH7v31DlVraSXgwcXKvfesObo4h7b/smQ4/ggGAUHr169lxJhNg+
	 ki7v3167gL8uuKR1uYJOg+25urPea86UpU45kNW0x7jUrhRMKlSMeBmYiFUQtGzbgtm4+
	 jqIgtAeuykYc3VCI9uCg7PzFTUnoTrkSsKFuTV9gycBiQsYy2koz5svRVWQCYC7P3i9CV
	 MBvpv+YJUbgdl+hqTTRo6XOoV6mDag+U906MlF8554+WSsMEiTpwrqlj+P5cZWzWMqoV1
	 sGb+vx/uoUvcxM+3uzP3ycqmOyT4vVnaBVMjL6sST2CkYUIggVIRWoT0zKmtOX4IwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128693;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vl0PVDoIYo3sKewraqNjNtogsSPBM/3BlcEkqNk9zdM=;
	b=uL27NGSjZTbK2JzIK6vAnYbMIPnrUjmylS6v3zZBZh+Sucm+tzhuAP6+6Gfu3kA8CpH4
	 QqWM34Op8kW8zV+/CbpDxO8jtcykcX1K6pzdqCBxutq40hDpaTJ7in5GOntRaQ1L8Obu5
	 XH69I0KzoVsUtqkKZjjUE9QgpXGnbtQgiYtX4+dFBMxBzsXHVXHGfbpCtaIXiMlwjbTuB
	 f1feAssiXgUhfS6u/5u0jv4r0Dgkaj8fBgItaZ0MGddTdPvBG49CdmSP4NP3E/C83qSKw
	 4ri8Nj/gxVV7ZZ+zONm3HqM2Gk4aOMcHXy2PGStj7+9MUx5uAG4n+Ie6uheopP2SkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=oSTucrMp;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4F9606A320
	for <keyrings@vger.kernel.org>; Thu, 24 Dec 2026 16:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4F9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=oSTucrMp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798128690; x=1798387890;
	bh=vl0PVDoIYo3sKewraqNjNtogsSPBM/3BlcEkqNk9zdM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=oSTucrMp1bPacXQlnh+MDDG2hTsbd4+UxOH9+pUEkrFFNRm7K71iWPB4sYV0qCf/Z
	 nwN7/a9+4yn7qqU89Do9VsYiz2Sbpum2hrM1pMTCBEKueoSOg+bt/MyOSg2OuDJAzD
	 ctCJj+4UfcibXMjSdqA8LrMaadCeNGvI4HZj62RRTpgSQ1B3fM0EIi5UUQyRXpGo9z
	 ZhssVseHW3JvSAtbxKZn43gYaiOGhyI+tmaXZnge2mVq/tDcYJ/dThJLFKmwGCk9Mp
	 8x14VKnmCD4U/UtZnp0tw/q74q+oV+IEkUXQjMy4c4SFpoJbxq+mMx7Cu9bFPr2sgv
	 dV7n3oKmrLF6g==
Date: Thu, 24 Dec 2026 16:11:24 +0000
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/2] pkcs7: Fix digest export for ML-DSA signatures
Message-ID: <20261224161103.3154473-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 27adb5be14bc983868510a7c06dbec69e5faaea4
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

pkcs7_get_digest() hands callers the digest of a message's content.
Its only in-tree caller, ima_collect_modsig(), checks module hashes
against the binary blacklist with it.

Since f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself"), ->m holds the data to be verified for
signature algorithms that digest the data themselves, such as ML-DSA,
rather than a content digest: the raw content when the message has no
authenticatedAttrs, or the re-tagged signedAttrs blob when it does.
pkcs7_get_digest() consequently returns -EINVAL in the former case
("No digest available") and the signedAttrs blob in the latter, which
is not a digest of the content.

With authenticatedAttrs, pkcs7_digest() has already verified the
messageDigest attribute against the digest it computed over the
content, so return the attribute value in that case: it is the content
digest under the signer's digest algorithm.  Without authenticatedAttrs
there is no content digest, and -EINVAL is still returned as before.

For algorithms that don't take the data directly, the exported digest
is unchanged.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digestio=
n it wants itself")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v2:
 - Resending unchanged together with a reworked patch 2/2.

Verified dynamically in QEMU against the current tree with a
detached ML-DSA-65 message signed by OpenSSL 3.6.5 with signedAttrs:
pkcs7_get_digest() returned the 107-byte re-tagged signedAttrs blob
under the signer's sha256 instead of the content's sha256.  With this
change applied, it returns the 32-byte sha256 content digest instead.
The certificate in the message verifies.

AI Disclosure: An AI assistant was used to assist with the analysis
and testing. I have verified the issue, the fix, and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 crypto/asymmetric_keys/pkcs7_verify.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git i/crypto/asymmetric_keys/pkcs7_verify.c w/crypto/asymmetric_keys=
/pkcs7_verify.c
index dc9b69478a52..1a44b70ed9d3 100644
--- i/crypto/asymmetric_keys/pkcs7_verify.c
+++ w/crypto/asymmetric_keys/pkcs7_verify.c
@@ -156,8 +156,20 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, cons=
t u8 **buf, u32 *len,
 =09=09=09=09 * intermediate digest. */
 =09}
=20
-=09*buf =3D sinfo->sig->m;
-=09*len =3D sinfo->sig->m_size;
+=09/*
+=09 * For a signature algorithm that digests the data itself (e.g.
+=09 * ML-DSA), ->m holds the signed data rather than a digest of the
+=09 * content.  With authenticatedAttrs, the content digest has already
+=09 * been checked against the messageDigest attribute, so return that
+=09 * instead of the signed data.
+=09 */
+=09if (sinfo->sig->algo_takes_data && sinfo->msgdigest) {
+=09=09*buf =3D sinfo->msgdigest;
+=09=09*len =3D sinfo->msgdigest_len;
+=09} else {
+=09=09*buf =3D sinfo->sig->m;
+=09=09*len =3D sinfo->sig->m_size;
+=09}
=20
 =09i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
 =09=09=09 sinfo->sig->hash_algo);
--=20
2.51.2

