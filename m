Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198038;
	b=yNRXcuD94CdRafjfVFxAL2Ry/QRkQpNGUNSul3hNTJEM/vP2wCBtBv7R2lTvtSVocmNY
	 nEdBhXpH/0U/fxKmSFUM778UChxUt0LDaW+nmN85VS40V2Y4fjpbhnICHYKrr/yWejWGc
	 4bftyeTZOlfh94P8+3g5KKZi9XVL62fSv+ad7b5f3hs85C2aBMtb4WxIN4fLMXYRXWIK6
	 vH5zY6colqdngtnkOES4FZ/DMheO3AJWiFBk9aEXgt2hH9W7fKUDADS6LchfJEKw9b//7
	 tQcZZggzCU09teKC9nDBg90iGi3npBY4Rb052fVzj1G8cSDrvDbwTelbRKnMsrMkMWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198038;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2FQv3V/zJ2mTdEm/1v4UPHYA8RhLyQpBahdbzB+wDyU=;
	b=zrxTUdNPpEr+AhRHctd4JJ6A5msQ01XzP/fEn3YUUkn53VaxiIdWSfDKNVuR/aLx219Q
	 l0bISYEt7SqFuiE+LbkaZS07psPdTUdvLI4FBEl12svwxZQKWwflPDcFH+HrclJ2Oy1hd
	 +IzTNvVBimdHsgl3ZnZWgRdSc9WrB2sppyljEi2J/4geTLonb4ybvmCryIBrEaTDUg+3i
	 k+B6BAphYytkHaBCGXK4kusA6f2d2ooHmzCsBKmxq9sTM/gqHwnhLF4aifKjIRaRMT2Jd
	 8ZPFLe+tdlSR+dw3EjUb8X0KlI1BXrFB/2UHF1oo9S0XKo6yNQOTIQFwr4rz9LpWnFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="g3f6/Lkk";
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D0F606A320;
	Fri, 25 Dec 2026 11:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D0F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=g3f6/Lkk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798198034; x=1798457234;
	bh=2FQv3V/zJ2mTdEm/1v4UPHYA8RhLyQpBahdbzB+wDyU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=g3f6/LkknONTlvcuauc5OJWvEnhyi+3xKa/MWQWBaLfM+NVzusNY2kSrQHtX02Emz
	 89ixhPz+mVN1yKduSJlWylw3t9loSewvuDd5a8OroRMoeKgtEfV9g2xvOAMYneQe8y
	 h63UaXeNCvictyimXkAPO8kxp/UEfJYxEf2pOHeo3lkaYoZMyffgmPCnKt1BLHPt8n
	 tuEjum5CKbAjtIFFq5x8cGnzM+qdIg7QSf12tbZX/DnPP1U9i0+IC+/os+c5lwVmkQ
	 XxBwDdb9LrvKAgMdmGNMao635meccRXWUfBdH74mzYvknVHPdIsfSkMQLrGu6MfLS1
	 FYt+BFqgSJawg==
Date: Fri, 25 Dec 2026 11:27:09 +0000
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, David Howells <dhowells@redhat.com>, Eric Snowberg <eric.snowberg@oracle.com>, keyrings@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Message-ID: <20261225112638.3254756-2-rc4d5a@protonmail.com>
In-Reply-To: <20261225112638.3254756-1-rc4d5a@protonmail.com>
References: <20261225112638.3254756-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: cd4ada276c360a37513687f9b3963f5fd175608c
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

Fix by hashing the detached payload directly with ima_hash_algo -- the
only algorithm IMA controls end-to-end -- so the blacklist check has a
digest to compare.  This matches the .blacklist entries only when the
list was generated in the same algorithm IMA is configured to appraise
with; a list generated in any other algorithm cannot match, and the
check fails open.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digestio=
n it wants itself")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v3:
 - Fail closed when hashing the detached payload fails, rather than
   returning true with a NULL digest.
 - Note the provisioning constraint on the .blacklist algorithm.
 - Keep the fallback on every pkcs7_get_digest() error: in each one no
   content digest was exported, so the detached payload hash is the only
   digest available for the blacklist check.

v2:
 - Hash the detached payload in ima_collect_modsig() rather than
   reusing iint->ima_hash.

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

 security/integrity/ima/ima_modsig.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git i/security/integrity/ima/ima_modsig.c w/security/integrity/ima/i=
ma_modsig.c
index e640a9a53508..3db45e2cb6b9 100644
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
+=09if (!rc)
+=09=09return true;
+
+=09/*
+=09 * No content digest was exported.  Hash the detached payload with
+=09 * ima_hash_algo so the blacklist check still has a digest to
+=09 * compare; fail closed if hashing itself fails.
+=09 */
+=09struct ima_max_digest_data hash;
+=09struct ima_digest_data *hash_hdr =3D container_of(&hash.hdr,
+=09=09=09=09=09struct ima_digest_data, hdr);
+
+=09hash.hdr.algo =3D ima_hash_algo;
+=09hash.hdr.length =3D hash_digest_size[ima_hash_algo];
+=09if (ima_calc_buffer_hash(buf, size, hash_hdr))
+=09=09return false;
+=09modsig->hash_algo =3D hash_hdr->algo;
+=09modsig->digest_size =3D hash_hdr->length;
+=09memcpy(modsig->payload_digest, hash_hdr->digest, hash_hdr->length);
+=09modsig->digest =3D modsig->payload_digest;
=20
 =09return true;
 }
--=20
2.51.2

