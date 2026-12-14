Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214620;
	b=VvTbbYQ2xqtMYUVv0c0IBpXPwYm9+jSMjNz95vF2n2reWy6KKoIzOPyi5/e0GzeuANvp
	 cxyjK/ejAjZCfcgu56jUqD4prSEHasAcq+Np3sxTQm/5OSaA7ce9cqvxfSE2tesxlPBK2
	 SCF19fI+mvYbG1mD7ravdiB2d/TneFrHynwEwjrGUrrOUwCQpBbkiWbu1J5WgogZnLrv5
	 iGV4lOaJ2dWn6XJvDq5zXLrsGCSVfoKAHU3YOXGxD9RivdttOL58vNcMsu7ihu2Exd2C0
	 d4SI4LtYA3HxaP0EMfi3OhV+9SrMOkVi7+63DFhp8RFfleHvimXYdkq60PMhzayMIhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D6LxsbC1w9x/qGb0n5S9I4tMB1tgsJWTD/cb4/ZlFeM=;
	b=PDt3IoOU27i1aIEY9Nln0gNhIR2e7RaJZxj1zpB7RdiBfXS3fA5NA3wfIe4A7RP0+z1p
	 M7LV6aR+I+dDbakd+ud5KWEOluBPaJYCAMW6ATOOx1wxxydqmGrtqzC5NaVIv7WGZSX7x
	 SI4YXOl0HFqPf58PeaXAydMaFmdkpbnSAE2c4i7bli7q9jiv6hbEIFsRZ2pRD+13WfUPJ
	 eaq+xfyfx7ilkvDzeqEjsap9ijrx0Z2dMSh9obU+SaRHbq0o8QfKCT2CyT10VSAT/Xxz/
	 +vjO5WxThPbgKKcx3AXpWttxBwCIH+/r5AJxHzqiIesL95gsDtsnhJD9SaCCPoiq0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l231hSd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 636CB606A31D;
	Mon, 14 Dec 2026 02:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l231hSd/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 64F6D1F01563;
	Mon, 14 Dec 2026 02:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214620;
	bh=D6LxsbC1w9x/qGb0n5S9I4tMB1tgsJWTD/cb4/ZlFeM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l231hSd/bTv6oNF2XwiLbfSu+efHhq0gcFVHck08ae3Qphy97nvoW7EMlvi/dCwZ5
	 xgG1tgp9wKyhNtCW5p/e8hzRWyvRC3IUkaOJ1Re5g311Hu2v2bCsOUFJMcfkiP9pYg
	 CIhrX61fKKlQaTeFuobA42mxPjeHApce4rmrTksbij/8u0O0AsTO+dZkDjlz9sn1jQ
	 2JM3L/MgwDs8Ft8Ed5fKvCyZ99guUTDMKeLEYpdmnOU3O0ju/HYCc1ccO656HpZs8v
	 D2+43YSGGkrHpFBGRKyDmQcHSxxvQwgtrH6rVz/3C0jLWZTyM1+KcR0vcLxNeEGxUk
	 W7r+WqfuzCIsw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Justin Stitt <justinstitt@google.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan McDowell <noodles@earth.li>
Subject: [PATCH v2 07/32] KEYS: trusted: Open code tpm2_buf_append_auth()
Date: Mon, 14 Dec 2026 04:13:54 +0200
Message-ID: <20261214021420.1799762-8-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214021420.1799762-1-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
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

tpm2_buf_append_auth() has a single call site and most of its parameters
are redundant. Open code it to the call site so that less cross-referencing
is required while browsing the source code.

Reviewed-by: Jonathan McDowell <noodles@earth.li>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 40 ++++-------------------
 1 file changed, 7 insertions(+), 33 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index f08f7eac39ab..fcac4ab80fa3 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -197,36 +197,6 @@ int tpm2_key_priv(void *context, size_t hdrlen,
 	return 0;
 }
 
-/**
- * tpm2_buf_append_auth() - append TPMS_AUTH_COMMAND to the buffer.
- *
- * @buf: an allocated tpm_buf instance
- * @session_handle: session handle
- * @nonce: the session nonce, may be NULL if not used
- * @nonce_len: the session nonce length, may be 0 if not used
- * @attributes: the session attributes
- * @hmac: the session HMAC or password, may be NULL if not used
- * @hmac_len: the session HMAC or password length, maybe 0 if not used
- */
-static void tpm2_buf_append_auth(struct tpm_buf *buf, u32 session_handle,
-				 const u8 *nonce, u16 nonce_len,
-				 u8 attributes,
-				 const u8 *hmac, u16 hmac_len)
-{
-	tpm_buf_append_u32(buf, 9 + nonce_len + hmac_len);
-	tpm_buf_append_u32(buf, session_handle);
-	tpm_buf_append_u16(buf, nonce_len);
-
-	if (nonce && nonce_len)
-		tpm_buf_append(buf, nonce, nonce_len);
-
-	tpm_buf_append_u8(buf, attributes);
-	tpm_buf_append_u16(buf, hmac_len);
-
-	if (hmac && hmac_len)
-		tpm_buf_append(buf, hmac, hmac_len);
-}
-
 /**
  * tpm2_seal_trusted() - seal the payload of a trusted key
  *
@@ -540,9 +510,13 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		 * could repeat our actions with the exfiltrated
 		 * password.
 		 */
-		tpm2_buf_append_auth(buf, private->policyhandle,
-				     NULL /* nonce */, 0, 0,
-				     private->blobauth, private->blobauth_len);
+		tpm_buf_append_u32(buf, 9 + private->blobauth_len);
+		tpm_buf_append_u32(buf, private->policyhandle);
+		tpm_buf_append_u16(buf, 0);
+		tpm_buf_append_u8(buf, 0);
+		tpm_buf_append_u16(buf, private->blobauth_len);
+		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
+
 		if (tpm2_chip_auth(chip)) {
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
-- 
2.47.3

