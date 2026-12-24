Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122285;
	b=ACcVXjAhQLALj+PY8HNHti1w9OBgcWxwuJJRjHnKA6ONz9lGCuSX539yucTHtkuyOwdr
	 1JsI5BRzuHS9RU15b99ubF2AI2xW18PgYgwr7w/dl/I8IBSjHtyhMs+aeqJL5WoNQw6Sz
	 DJsL2lwMPkZDzamBJGtlxcAXiH0N8ysXX9S20gJXTOJnteKlLqm/x3KjgHNMVfm62M0GG
	 eYUS1kf1QWsqU5mVywlLwugl5v2kkHQ9/aEplZm2HySwybfi/7c0rkBuoMbg3J8kvhIDH
	 87SeAozlKtivkafuJXvNUneuTh+Wa7L5BxsR7ecyI/YPfwth+tNFYcO8gehGSbJqCDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122285;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KIKHD1dR9MF8dqIIY5v4DRBNY3P2vL8n91RujFOTP58=;
	b=RnYZlsxkXrq+ZpZgA4pBY0DhUnIBd1xJTwidDGfo9iprA/HmTtlqmgiInWHDw+P7bqmt
	 33J0oa+AZC0oFTlc0qJSIJQFODXRSsOVWWMjlsYV6mLOHKoABcmugt0Oem/MLBxaOW/bq
	 Des6/rq13zvupcmA2uRYWlzE33OplkV7Ohd+R2puTZRv2Dg4d+Nm9VruRGYJ+sIFECxDy
	 xqpyhv0cANRdaLl9Vx2rLGSoqPqBcQNUqEVufqaLAKi/1p7pMKU20ktSUJCtaUGLtO+KP
	 1dJMj9MqJWlbHUUzWKn+sH8CfgJ/G4T2gzudP9jfuGO+TBmCxXKD4bcOZwSwuWHrF1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=a9atmVyX;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFF4606A31A;
	Thu, 24 Dec 2026 14:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=a9atmVyX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798122282; x=1798381482;
	bh=KIKHD1dR9MF8dqIIY5v4DRBNY3P2vL8n91RujFOTP58=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=a9atmVyX31uf6GWPJgPkTpJiApPJacRUkaUeVbhgOiKURGzLpWayGfOGlIdcQ4qgz
	 MPCjzsu+eobCKXD8asNGfn7+JX4zZClMAfnamwnRI5bx5oLreTy6AhchVeL0KvZL7L
	 cgJkCswZntZZwHUCB1+9MpdMO5E1MWCYQcHx7R8exZS41l/js5Js7RCddQXrPJQrM5
	 iFLrXiUfwt8vVrcc5t0gpYB2GWPVJfghdLg8M2hUHpIw+vCsFRAsK/oxOJPsUQhpTn
	 +mmbATUPQR18uipUQfToDHv3lyoLl5NlfEZLkp2kVZcHId4yraWp6Tfj4jW8Jdsjaz
	 O+WIaPxNuNLJw==
Date: Thu, 24 Dec 2026 14:24:34 +0000
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, David Howells <dhowells@redhat.com>, Eric Snowberg <eric.snowberg@oracle.com>, keyrings@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Message-ID: <20261224142355.3088919-3-rc4d5a@protonmail.com>
In-Reply-To: <20261224142355.3088919-1-rc4d5a@protonmail.com>
References: <20261224142355.3088919-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: b7bb4a4dce112629f81b046bf409eb6f9a39afef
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
signed content but ignores its return code, which is -EINVAL for an
ML-DSA modsig without authenticatedAttrs: the content is signed
directly and no intermediate digest exists.  modsig->digest stays NULL.

ima_check_blacklist() then calls is_binary_blacklisted(NULL, 0), which
builds the key description "bin:"; no blacklist entry can match it.
Hash-based revocation therefore fails open for ML-DSA modsigns: a
module whose file hash is on the system blacklist still passes
appraisal, and no blacklisted-hash measurement entry can be produced.
Appraisal and signature verification themselves are unaffected.

Fall back to the file digest IMA collected itself when the modsig does
not provide a digest.  Modsigns that do provide one are checked exactly
as before.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digestio=
n it wants itself")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
Verified by inspection of ima_collect_modsig()'s ignored return value
and dynamically in QEMU against the current tree with a detached
ML-DSA-65 modsig without authenticatedAttrs: pkcs7_get_digest() returns
-EINVAL and is_binary_blacklisted(NULL, 0) returns 0, so no blacklist
entry can match.

AI Disclosure: An AI assistant was used to assist with the analysis
and testing. I have verified the issue, the fix, and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 security/integrity/ima/ima_appraise.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git i/security/integrity/ima/ima_appraise.c w/security/integrity/ima=
/ima_appraise.c
index 134174d2e3f0..f0952ae65314 100644
--- i/security/integrity/ima/ima_appraise.c
+++ w/security/integrity/ima/ima_appraise.c
@@ -439,6 +439,17 @@ int ima_check_blacklist(struct ima_iint_cache *iint,
 =09if (iint->flags & IMA_MODSIG_ALLOWED && modsig) {
 =09=09ima_get_modsig_digest(modsig, &hash_algo, &digest, &digestsize);
=20
+=09=09/*
+=09=09 * ML-DSA modsigns carry no intermediate digest for IMA to
+=09=09 * use when signedAttrs are absent, so fall back to the file
+=09=09 * digest IMA collected itself in that case.
+=09=09 */
+=09=09if (!digest && iint->ima_hash) {
+=09=09=09hash_algo =3D iint->ima_hash->hdr.algo;
+=09=09=09digest =3D iint->ima_hash->digest;
+=09=09=09digestsize =3D iint->ima_hash->hdr.length;
+=09=09}
+
 =09=09rc =3D is_binary_blacklisted(digest, digestsize);
 =09} else if (iint->flags & IMA_DIGSIG_REQUIRED && iint->ima_hash)
 =09=09rc =3D is_binary_blacklisted(iint->ima_hash->digest, iint->ima_hash-=
>length);
--=20
2.51.2

