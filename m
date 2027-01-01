Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820653;
	b=sQJOirIKKBzfRr5b2btIn3H+2jDGvH7kmHZZuXI9XXuJVakyzmiYdDRqnT6EHLCjqloK
	 z7VWw/SFFOO/9s3Dug4xf/QlCVnjeHVaczLXLPD2DRwwVCqQpW7B7piKI1Hnno5mYXP/y
	 KZ4e8qyzXxuGn1AfbsgdfeZdCJqmmYn/xmDovTNVW1QE7w1T1ZEIaYBStPBbXKYpjf7ZV
	 zWJoVyB4EtYjWHUEP1Xl2ouDVR+3scJsyRW9knv4QzTzfK4tNdmEjSmQiS8D44f24K+E4
	 QeMV2xcyGTFGgj8GKLRdKPbEJR3+8HbccuyZ7afaxqNyr5/2aeI//lpWjyOT3NcVAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820653;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pHHZWPT/L6sTTEffJzbBAoytmkrrYNgk9kF0f4ktYqE=;
	b=I1cLmI7egCJhi1xJh3z3ff7MU4XfYC6xWLyBsPow5CYpR6Y63NqJ4voGfX2zqLmd9d6L
	 4LNURmyuKvCIK9s/NI3eSrVrhi15/ki5dqqNkTSflAqEEoGO0cs4apObdGBU/zVXAHybg
	 drTKnGwy4WcZV4EB6U43mB7AThZt0SQRhcJ5dA3EgvHn+e1JQ2eBXM009CP0YdEQbeB/o
	 3Wn9AoFIu6KkP2eEJJYueDnyWK7vbafqI1n9tgu25QxeLqusUYJlkvViZkAyey/fAk5nk
	 eotGPujzzIbvKcn2+1aYAdAbPA8j7r23qLjb1JucB12ZvK7VmK678yTnG5yIu+tLnEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=h4T2Vufr;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94C8606A31F;
	Fri,  1 Jan 2027 16:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=h4T2Vufr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798820651; x=1799079851;
	bh=pHHZWPT/L6sTTEffJzbBAoytmkrrYNgk9kF0f4ktYqE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=h4T2VufrWhtv1KkId8CQYtYl0P6PAWBu/sdP4DuOVg/sd3XtpDBeGD14zL4MjkwBp
	 Aq8gNFOyJXz+QSv5E1utNZrS8eHZksHpHsjP4buCpOeGHol9XgHWVtKkRtHlWCH43B
	 cD7EpL+tHQuhIEa/q1B7MhYvJ6jYit2/Rr67mlJYzHaZbIOf6QljoIHqC6X/hb68+E
	 e0gVVwigk4Ai/25e3r6F//Fv+5cK+nyJPF5xpVFIH7aANMvR6RBVGSGxWX5cWActCE
	 U62bpXCsS1s1uGihBVzFa5h8YqglMtsXRos9olErE8CRQQeFM5+gsNdypr02m5PtjR
	 rQEjpjQNGKLyA==
Date: Fri, 01 Jan 2027 16:24:03 +0000
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, David Howells <dhowells@redhat.com>, Eric Snowberg <eric.snowberg@oracle.com>, keyrings@vger.kernel.org, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v5 2/2] ima: Fix blacklist fail-open for ML-DSA modsigns
Message-ID: <20270101162336.93537-2-rc4d5a@protonmail.com>
In-Reply-To: <20270101162336.93537-1-rc4d5a@protonmail.com>
References: <20270101162336.93537-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 808e0f626bffbef62b4f701df996a57f2c9a22bd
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

Fix by hashing the detached payload directly with ima_hash_algo when
pkcs7_get_digest() returns -EINVAL -- the case where no content digest
exists by design.  ima_collect_modsig() has already stripped the
appended signature, so the buffer it holds is exactly the data the
blacklist entries cover.  The .blacklist entries must be generated in
the algorithm IMA is configured to appraise with; a list generated in
any other algorithm cannot match, and the check fails open.

Every other pkcs7_get_digest() error (-EBADMSG, -ENOMEM, -ENOPKG,
-EKEYREJECTED) now discards the modsig, so appraisal fails closed
instead of running a blacklist check against a digest in an algorithm
the message never committed to.  This also changes the d-modsig
template field: for modsigns without a content digest, IMA now records
the payload digest under ima_hash_algo where it previously recorded
nothing.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digestio=
n it wants itself")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v5:
 - Resending unchanged together with a reworked patch 1/2 (Tested-by
   tag added).

v4:
 - Restrict the fallback to -EINVAL, the case where no content digest
   exists by design; every other error now discards the modsig and
   fails closed.  (Sashiko's automated review.)
 - Note the d-modsig measurement change in the commit message.
 - Update the ima_collect_modsig() kernel-doc and the
   ima_collect_measurement() caller comment to match the new return
   contract.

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
the payload digest appears in the measurement list; appraisal never
runs for that file.  The same file with a modified payload passes the
blacklist check and fails later at signature verification.  Repeating
the same test on a pre-fix build of the same tree:
is_binary_blacklisted() ran over no digest, the blacklisted module was
denied only later at signature verification, and no blacklisted-hash
entry was produced.

AI Disclosure: An AI assistant was used to assist with the analysis
and testing. I have verified the issue, the fix, and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 security/integrity/ima/ima_api.c    |  3 ++-
 security/integrity/ima/ima_modsig.c | 27 ++++++++++++++++++++++++++-
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git i/security/integrity/ima/ima_api.c w/security/integrity/ima/ima_=
api.c
index 8aa419565c7b..d719ce0a299b 100644
--- i/security/integrity/ima/ima_api.c
+++ w/security/integrity/ima/ima_api.c
@@ -262,7 +262,8 @@ int ima_collect_measurement(struct ima_iint_cache *iint=
, struct file *file,
 =09/*
 =09 * Always collect the modsig, because IMA might have already collected
 =09 * the file digest without collecting the modsig in a previous
-=09 * measurement rule.
+=09 * measurement rule.  A false return also covers digest-collection
+=09 * failures, which discard the modsig.
 =09 */
 =09if (modsig && *modsig && !ima_collect_modsig(*modsig, buf, size)) {
 =09=09ima_free_modsig(*modsig);
diff --git i/security/integrity/ima/ima_modsig.c w/security/integrity/ima/i=
ma_modsig.c
index e640a9a53508..24b55c6426fc 100644
--- i/security/integrity/ima/ima_modsig.c
+++ w/security/integrity/ima/ima_modsig.c
@@ -23,6 +23,7 @@ struct modsig {
 =09/* This digest will go in the 'd-modsig' field of the IMA template. */
 =09const u8 *digest;
 =09u32 digest_size;
+=09struct ima_max_digest_data payload_hash;
=20
 =09/*
 =09 * This is what will go to the measurement list if the template require=
s
@@ -98,8 +99,12 @@ int ima_read_modsig(enum ima_hooks func, const void *buf=
, loff_t buf_len,
  * calculates a separate one for signature verification.
  *
  * Digest export is best-effort; not all signatures expose a single digest=
.
+ * When no digest can be exported (-EINVAL), the detached payload is hashe=
d
+ * with ima_hash_algo instead.  Every other error discards the modsig: the
+ * caller treats the file as unsigned.
  *
- * Return: true if the file data was supplied, false otherwise.
+ * Return: true if the file data was supplied and a digest is available,
+ * false otherwise.
  */
 bool ima_collect_modsig(struct modsig *modsig, const void *buf, loff_t siz=
e)
 {
@@ -118,6 +123,26 @@ bool ima_collect_modsig(struct modsig *modsig, const v=
oid *buf, loff_t size)
 =09/* Ask the PKCS7 code to calculate the file hash. */
 =09rc =3D pkcs7_get_digest(modsig->pkcs7_msg, &modsig->digest,
 =09=09=09      &modsig->digest_size, &modsig->hash_algo);
+=09if (!rc)
+=09=09return true;
+=09if (rc !=3D -EINVAL)
+=09=09return false;
+
+=09/*
+=09 * -EINVAL: no content digest exists by design -- ML-DSA without
+=09 * authenticatedAttrs signs the data directly.  Hash the detached
+=09 * payload with ima_hash_algo so the blacklist check still has a
+=09 * digest to compare; fail closed if hashing itself fails.
+=09 */
+=09modsig->payload_hash.hdr.algo =3D ima_hash_algo;
+=09modsig->payload_hash.hdr.length =3D hash_digest_size[ima_hash_algo];
+=09if (ima_calc_buffer_hash(buf, size,
+=09=09=09=09 container_of(&modsig->payload_hash.hdr,
+=09=09=09=09=09      struct ima_digest_data, hdr)))
+=09=09return false;
+=09modsig->hash_algo =3D modsig->payload_hash.hdr.algo;
+=09modsig->digest_size =3D modsig->payload_hash.hdr.length;
+=09modsig->digest =3D modsig->payload_hash.digest;
=20
 =09return true;
 }
--=20
2.51.2

