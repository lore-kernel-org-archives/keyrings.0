Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702486;
	b=MfzxZT6mHZHJXazq+sIikuWuEboGamkawLUv2QBoFtG8yALd3t7PNH+ecAoKGNorECS6
	 TvyU8Wfok3JSwTADPhuqftIcouT+oaxB3ZikQF2cmrvLrpJwXptLhhmzlA1tNegyXuHO3
	 iCeu0qGBbYbMDiwtq7pcFOJWVUMSmBIsnovWiEBX9VWjuvU3QNmTnfn8HX57g9/9Ub0sv
	 x+0373GyhgK/9DQ3RrRWnuIKwzH2Ik1rwbuXE+rE3pgd74562rR7PmppCgLYF3YPZ/U2S
	 9wfbG8rBCz7zoSRmSLFzcGAfrJzH6JqFL3j6vBCv+kNPlb/VU4t/wcdpBYRKrD3Azbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omz5j2v/e2oYrmvkHP37KCjonwEr97BUi43SYp3H9jM=;
	b=XqJoGM1TPGqNPNVOKvXsIhYb0EED89MOs+xpeoQBnJilXzoH2/ZCHr+E0wSHJ0IJ15Ej
	 yRI07yiJazAEQ7ir0000tpc1CrMSIMSsyWG9IKuQxtgNpUuUsp2sMO15KOfXV10/vUfnM
	 VLne77xWmELk9VvtInwzBB9OBppAUv1AXJg7eanG+ussDvgt6fYin0q/NslHd4ja6pBns
	 y1wWvDDZOVIGsn1iACSq1ikWQtNgAWkgw9MKVQiE+Piug/PgaT6I0vTfK3D+jEH1jegku
	 5ASOH/XkStuSmCWfwWEu8Loi79QZICwMuUvtTmtQq4PWoulPtNZfEDdQlsZSjeWrspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mg7D0Bpj;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7ADC606A683
	for <keyrings@vger.kernel.org>; Thu, 31 Dec 2026 07:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7ADC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mg7D0Bpj
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so1207776a91.3
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 23:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702485; x=1799307285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omz5j2v/e2oYrmvkHP37KCjonwEr97BUi43SYp3H9jM=;
        b=mg7D0Bpj/BsImxqE8gVWZKsx8Aoe/CNaubYPvWH9H7xb+XJuBZ/0oZHlhQokaX5eOf
         vG7bYQos1XgTLzemqFoonZe3t50Pn9s/KAC031RGXc02o0cW5D6tA6QHfTsdyk6Iy/7a
         CeDT183wLQXmMY/XwV9u9D5KOSUxXGYXcSUl/5in+VjNDls4WPwxGoss8Eqw9kHxb/ne
         IrGOgNl1u6LS1ZVDB/hhi+CKD81aEfwZR6yfNaYRYuxuuHjvWD/t2hNcF2kiEaKauS9G
         9JGKvBSrv3v4S0tjgzUxpbMrI9ylLxGUno4WqGDYJbrJzH4VOuvkVSn0RDNiQrWZwsXf
         SReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702485; x=1799307285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omz5j2v/e2oYrmvkHP37KCjonwEr97BUi43SYp3H9jM=;
        b=Z2yztE+uRY0/YnrKXb2UfC2ink2Ttrxn84NAdDHeMdL+e3AVroMo0UoPS/z0UtCypM
         6GPp13dfzKUBBydd746/o/SV5o91nNG6VQR90hvEtD7/8QySGDLVEzi7j90RCjUHIEII
         n9HIB3rWsEde6KSiXMVcIpU26Vih5vfKDNgOG/QzL1aq5MHKxAdSIS0tEhHbz8D9PKb9
         ihcbUfOjACMPE5teTVevYD2RLcB+nOMWORIYhxifEUp23dpiEhpMCBb2eG+lQiXLwULN
         Xhk9YAaiLy53desEpjHxANK0mi7T/dfGmO9GgA78MXAABWJeq68JeRTOUisbc6Y6ylz3
         lXOw==
X-Forwarded-Encrypted: i=1; AL+hErH2JzYfJ8tylWKXBbq4w63HhkykhEl/yROpPyg8Nxre5JAvcblDaIyoOzMESlXKA+72po6z6GJFJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyKiFOqELb5h0ePM8eSZjPTBpfA4MP6bDcnPH+FTnVPt89J6Aa
	4XSl+eCtziG0/FlXYnO64X3zBmFdf2gO1gDblai1/LNidEqTvvR4u0oH
X-Gm-Gg: AZFdTZdMz7l7DaONjYUAAsfn5396zv/nFZqjKcstHxeybGsVhdoVKxIwO2oT8hPuiLw
	5M2oQ4w11OdN78J8mJGjDLcF46rb6f9QcGVbyu7kcp706kYMJ/xqX4ce0+/kozscG/V9kykHdio
	MTtQyhhbhEwwRWFY0EFGDgBMXDurC/QWQYA63RjqlpZw1hmDv9iLHNgRLgTQyoFh4XBhh8diHrM
	2+vPf7mWkIW5gdVyi3mS08ilu5s/uVoxS4piI9PZoYS2NLnaXrJwT2wD775+lWU6etNaN8PLld0
	yWHHV2PEZ1d1PxROjGI3TTGh2Tdg0Vf0glSYrS7J26HVoY7fkYx9Y75UFbdr+TuOECNKGRLYd9n
	nF0mWUgxastibs687GDaf/xM4UYvJ0JEa1179wTPBNQ15l4l75woYtH9fyOBP5XQF60PDHJnP+U
	s9DVFNrl+meDcM+tiKQq5BBS7iojLQO+w9zy1PhzHl5dkDyNtRN6+o8RR1rRSWGWymNrugCpn+m
	A39weJP4k6YFuo9zx8w3tOPX10c48rxjx9+AJeKU1xB9HOOX2DZtg9MEroYLvzD1r4XyDbeBbHc
	V2T9nTUamP0YLpn/vFaZ9yWJ/+40jzsb8lO6MoOMkiNMorE=
X-Received: by 2002:a17:902:e746:b0:2f7:395c:56f6 with SMTP id d9443c01a7336-2f772300127mr388458265ad.2.1798702484954;
        Wed, 30 Dec 2026 23:34:44 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm171869415ad.5.2026.12.30.23.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:34:44 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stefan Berger <stefanb@linux.ibm.com>,
	linux-crypto@vger.kernel.org,
	keyrings@vger.kernel.org
Subject: [PATCH 2/2] pkcs7, public_key: Reject empty digests and unsupported X.509 sigs
Date: Thu, 31 Dec 2026 15:34:34 +0800
Message-ID: <20261231073434.3134071-3-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231073434.3134071-1-wirsbf@gmail.com>
References: <20261231073434.3134071-1-wirsbf@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When x509_get_sig_params() fails to allocate a signature hash algorithm
with -ENOENT, it sets cert->unsupported_sig = true and returns 0, leaving
cert->sig->m == NULL and cert->sig->m_size == 0.

Three gaps in PKCS#7 and asymmetric public-key verification allow such an
empty digest to reach the underlying signature verification algorithm:

1. In pkcs7_verify_sig_chain(), the x509->unsupported_sig check is placed
   inside if (x509->self_signed). Because x509_check_for_self_signed()
   skips setting cert->self_signed when cert->unsupported_sig is set,
   that check is unreachable, and non-self-signed certificates with an
   unsupported signature algorithm are not pruned.
2. In pkcs7_validate_trust_one(), last->unsupported_sig is not checked
   before invoking verify_signature() on last->sig against the trust
   keyring.
3. In public_key_verify_signature(), a NULL sig->m with non-zero
   sig->m_size is not rejected, and an empty digest is not rejected when
   !sig->algo_takes_data and a non-"none" hash algorithm is specified.

Fix all three sites:
- Prune any X.509 certificate with x509->unsupported_sig in
  pkcs7_verify_sig_chain() before checking x509->self_signed, preserving
  direct trust matching of certificates already in the trust keyring.
- Skip verifying last->sig against the trust keyring when
  last->unsupported_sig is set in pkcs7_validate_trust_one().
- Reject (!sig->m && sig->m_size) unconditionally, and reject
  (!sig->m || !sig->m_size) when !sig->algo_takes_data and sig->hash_algo
  is set to a hash other than "none", preserving empty-message
  verification for raw ML-DSA and unprefixed RSASSA-PKCS1-v1_5.

This issue was identified with AI-assisted code review and verified by
the author in a KVM guest using both keyctl(KEYCTL_PKEY_VERIFY) and
PKCS#7 module signature verification tests.

Fixes: 6c2dc5ae4ab7 ("X.509: Extract signature digest and make self-signed cert checks earlier")
Fixes: 00d60fd3b932 ("KEYS: Provide keyctls to drive the new key type ops for asymmetric keys [ver #2]")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 crypto/asymmetric_keys/pkcs7_trust.c  | 3 ++-
 crypto/asymmetric_keys/pkcs7_verify.c | 5 +++--
 crypto/asymmetric_keys/public_key.c   | 6 ++++++
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 82ff3d2bb..fbb6221d6 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -83,7 +83,8 @@ static int pkcs7_validate_trust_one(struct pkcs7_message *pkcs7,
 	/* No match - see if the root certificate has a signer amongst the
 	 * trusted keys.
 	 */
-	if (last && (last->sig->auth_ids[0] || last->sig->auth_ids[1])) {
+	if (last && !last->unsupported_sig &&
+	    (last->sig->auth_ids[0] || last->sig->auth_ids[1])) {
 		key = find_asymmetric_key(trust_keyring,
 					  last->sig->auth_ids[0],
 					  last->sig->auth_ids[1],
diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_keys/pkcs7_verify.c
index dc9b69478..ca9137a88 100644
--- a/crypto/asymmetric_keys/pkcs7_verify.c
+++ b/crypto/asymmetric_keys/pkcs7_verify.c
@@ -248,14 +248,15 @@ static int pkcs7_verify_sig_chain(struct pkcs7_message *pkcs7,
 			pr_debug("- authkeyid.skid %*phN\n",
 				 sig->auth_ids[1]->len, sig->auth_ids[1]->data);
 
+		if (x509->unsupported_sig)
+			goto unsupported_sig_in_x509;
+
 		if (x509->self_signed) {
 			/* If there's no authority certificate specified, then
 			 * the certificate must be self-signed and is the root
 			 * of the chain.  Likewise if the cert is its own
 			 * authority.
 			 */
-			if (x509->unsupported_sig)
-				goto unsupported_sig_in_x509;
 			x509->signer = x509;
 			pr_debug("- self-signed\n");
 			return 0;
diff --git a/crypto/asymmetric_keys/public_key.c b/crypto/asymmetric_keys/public_key.c
index d71747d93..635d2b356 100644
--- a/crypto/asymmetric_keys/public_key.c
+++ b/crypto/asymmetric_keys/public_key.c
@@ -390,6 +390,12 @@ int public_key_verify_signature(const struct public_key *pkey,
 	BUG_ON(!sig);
 	BUG_ON(!sig->s);
 
+	if ((!sig->m && sig->m_size) ||
+	    (!sig->algo_takes_data && sig->hash_algo &&
+	     strcmp(sig->hash_algo, "none") != 0 &&
+	     (!sig->m || !sig->m_size)))
+		return -EINVAL;
+
 	/*
 	 * If the signature specifies a public key algorithm, it *must* match
 	 * the key's actual public key algorithm.
-- 
2.98.0

