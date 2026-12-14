Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214643;
	b=LsUWCc3v6d6+/hZdqpc02cwm3kVofMZx6xKPkKY2AbCrBypdknCBfvq6apfO8cAWNATM
	 HFiVkfrbyhIfNUQCJHvckydMv8Oa7QCpZRwmKq0dXn1jkZWB42q8nf5LFt908MnuPH2Fq
	 NRKZ5d9sppApmmlhPivhlMikWf5wx4F0HqZN4zuJlzfMsLliPv/xZ6zQSaYDAOW0eDGbO
	 MkQDtJwOTMpwS5alqve4kfJQuD1M8bco/iyq9csJPf0/ZsWXw6Rfe0E21ogzAzrGHXY1n
	 XiFnaaIXPGfvKyCXw/ONlp6xiFJkHnbRjQe9lJuGN68bT7/JHWQTKmHdacFj7LAIMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A9X/D1ojruLO1ug8fYiKdRer697+l1nUkL1NcjQSbNQ=;
	b=Bnj0Fw9L8gYK+hXY4vQQUP9+lZ8tprpypf584YuyrQ94HzAvqR+f8pRIJXHJhCKqsLlj
	 GNGvsJKK/x/Y6PCYhurhYsh+5PohwGZNCTGJwY+JM848MljsOddYU0pNsLgjyljUycXYx
	 qXbPOTfybBWSFfxOEqUUcfFZajnEZvKD4tVAbXUW1W8bWm4aisHnKC1twDM/QTA8LsxVN
	 IQLaw9LaI8yfA2WkRdHLqtaH/Axq65wLxcXvNHXOsdz7y1Tw0LHK0H8biMTasO+MLIzKT
	 MQQBloPquCP4xRO2IT127QEvMf1F2iz2R2DTfNALw/+Yk07ttmkRynPUhwb32jxUrAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsOjL7ke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 27CEC606A31D;
	Mon, 14 Dec 2026 02:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsOjL7ke
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 40EAD1F0156E;
	Mon, 14 Dec 2026 02:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214642;
	bh=A9X/D1ojruLO1ug8fYiKdRer697+l1nUkL1NcjQSbNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SsOjL7keRpR/a7qnE03AfT63Z20v/GdqhPT9djNvtX6CZfJQ5nsx3Ge3S4AAHK8Fn
	 WcJZw0Y63z9dnIxgi0hk1NensYk+Lfv0g8dUwskUhsH/XJ44uNY6dt+UgCvMHbOWS9
	 C7Sgm+4yPoeH4sttE1XvDUX/PnS0GeByWWfEz3wuxbnkP5mVnHePI/7Lzijcn3N/ZK
	 FoDyBtbUpK/YolR+SDMbKc67mNmuv/oj0EKNH7zE1CFwZ1bSt9k90Ntz2BLnqSXDEw
	 P4kR5p7oDpp/R9gW+cAvqSURUFwiYUV6YeLbEtsZpAA3b4ibAMiAC6Cquc2erOIqgz
	 T7HsOmj6a8vfg==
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
	Shuah Khan <skhan@linuxfoundation.org>
Subject: [PATCH v2 13/32] tpm2-sessions: Authenticate the session attributes in the response
Date: Mon, 14 Dec 2026 04:14:00 +0200
Message-ID: <20261214021420.1799762-14-jarkko@kernel.org>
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

The response HMAC covers the attributes returned by the TPM. Using
the command attributes instead assumes that the two bytes are always
identical. Use the byte read from the response for HMAC verification.

Fixes: 1085b8276bb4 ("tpm: Add the rest of the session HMAC API")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 3df3e29bdbfb..178d977cb618 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -859,7 +859,7 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 	hmac_sha256_update(&hctx, rphash, sizeof(rphash));
 	hmac_sha256_update(&hctx, auth->tpm_nonce, sizeof(auth->tpm_nonce));
 	hmac_sha256_update(&hctx, auth->our_nonce, sizeof(auth->our_nonce));
-	hmac_sha256_update(&hctx, &auth->attrs, 1);
+	hmac_sha256_update(&hctx, &session_attrs, 1);
 	/* we're done with the rphash, so put our idea of the hmac there */
 	hmac_sha256_final(&hctx, rphash);
 	if (crypto_memneq(rphash, &buf->data[offset_s], SHA256_DIGEST_SIZE)) {
-- 
2.47.3

