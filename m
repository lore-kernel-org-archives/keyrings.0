Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121974;
	b=2K7zu/HHJG6/BVaF9or1c791gf5tgc8sGlvci64MX4I6FXSC8vhO1w50QOEmuTtd5G7x
	 nlC8xnD4ySgurtOJkIBbs04smxC/lXBbmhzlciNbv2xaXcMH7LQGuB5m4UFpGXRflydKZ
	 matyAJPNXHav7GhoTqa/Exnm8ofYtfSeDlqsQNw2CZuwqWwaLsn8KA3SI0ZIKdSJn9oA2
	 j80E+ZapdNQKMtJBOtcB9/pTj4lRCvlJJbFxwFVxKU5udfsgne8NxZ6Ad57mM/BaWBUu9
	 PyWhIwbQmdhOqpjPVXcweAb6hLcHd5PZz3ia+VnMjcg/rKz5luPTpoMRxBnL6SeRgvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UWX90XFQ8lqxAaGkUIXMv26Njx21uogWrfB0ULoGCu8=;
	b=Gb8yKr+YN9xpcG2dtfqnKn7l/Spf5exfrNvilzCfwVnqKQqGsF4ZQGhTDG/ywENi9T2V
	 7OLvQrnNdgHymIHcPbXO/kFa2wbv+m6m6KALG1M6wasUqb04Y4tan0dJbHrb3pxTOHtnS
	 00zEMOcBlww69znrGDfxP52IaNZ4EnBrCxYKKkaU/VU7IHWY2oiUq7IZsOkKIUXaZqtVv
	 ElaZ0i5nsbL59Kn/ATVGxlGgtzV7Uqtt8Ate2hVOwujQxQJ3i2jjF5LoXKDYnA/NY3X8A
	 i6ROBPRdBwLVcz0bA7ZuTauhipvHuqaTqRKyYSEkvjyAGws9kHMF2nnQGBznugKFwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwFQxRfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 95610606A31A;
	Sun, 13 Dec 2026 00:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwFQxRfZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A22821F01567;
	Sun, 13 Dec 2026 00:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121974;
	bh=UWX90XFQ8lqxAaGkUIXMv26Njx21uogWrfB0ULoGCu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hwFQxRfZxXPL5G0KOn91o6aSnDvzP5nLp/SiP3m1bDJGYA+oqoVMtYBz4NBRKjXuc
	 5xqNz4wrMmRulbqwnNiE3SpUrdkvHhc8J4Y10hoYgwJBRJkefQTsUwuVkVYmg6ymMR
	 9pITMVvfDl1NJg9QSSBBJSmapRJRjdKKLaKLMly9Sv6+AQFTE8zKs57ZuYf5VJAKmT
	 PKdao0nOoB/sHnblgD2YT1FpzjnFjuJsXbvMGwSB/Mr8jAUyXjT66nenkN8NTUg/hJ
	 O51aTqg2nvHV9jp15el0m3kIc5iqKCbIEgg6pUJH5LM4VxzNJucg3EqwkhYA2G1puE
	 W4Bc7/J2yLMlw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH 1/2] KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
Date: Sun, 13 Dec 2026 02:29:50 +0200
Message-ID: <20261213002951.116290-2-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213002951.116290-1-jarkko@kernel.org>
References: <20261213002951.116290-1-jarkko@kernel.org>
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

TPM2_Unseal requires TPM2_ST_SESSIONS, and tpm2_unseal_cmd() always does
set up either password or HMAC session.

Remove the branch in tpm2_unseal_cmd() conditionally setting
TPM2_ST_NO_SESSIONS. It is faulty but luckily it is never exercised at
run-time, and thus does not cause regressions.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 30188a0ec676..d1888bc941bd 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -497,10 +497,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_header *head;
 	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 data_len;
-	int offset;
 	u8 *data;
 	int rc;
 
@@ -540,15 +538,9 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm2_buf_append_auth(buf, private->policyhandle,
 				     NULL /* nonce */, 0, 0,
 				     private->blobauth, private->blobauth_len);
-		if (tpm2_chip_auth(chip)) {
+		if (tpm2_chip_auth(chip))
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
-		} else  {
-			offset = buf->handles * 4 + TPM_HEADER_SIZE;
-			head = (struct tpm_header *)buf->data;
-			if (tpm_buf_length(buf) == offset)
-				head->tag = cpu_to_be16(TPM2_ST_NO_SESSIONS);
-		}
 	}
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
-- 
2.47.3

