Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214624;
	b=pAfbHH3xvJMg/FuJgVFbvLCO0Bx5r+XqLWJxT7tVgklCICi+6uYuDfuLcS/gbk3PBJAi
	 uSYDF6VgsNN2mkJCzTKV7K8NC/6oFqcQnaWQTU2sf5mIb8uAfQn9ElFnpBW0IGvykLQJy
	 f0hGTnRMY4ZJhRMj4hXVn31M/xMa4EMonHKZw+svmdzgwtZfuNR9w1eQmMwfm0WQNyu9E
	 FI89PPp8B7IP/WYXfhAn2OtUwHTTY4FMO5c1WrTsXQcQgbURZ+JGVfo5VB8z0Mq7vziO5
	 GDCWkkm0/rht3HNiJmLWFErZ0G8x5Cb5U7C/s8BkHFjbdpNPxgxHgEwmgecG1Y+B/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ElVb5ZPumr4MgTRc0X6AoKJQaVfANQ4NFnhNgDbkWvA=;
	b=zVnSfl6Let0xr/06LF50S1Zs2snV1+gPHBJaFAgAuGtCtmPBjqRCmjhFENZ9ZBuvaqyD
	 PAThdOG0tWwux4eQU02AvdwONArS2aieCsVLFnyBOBppL2XZliVKgBi3ZtcvTMek1+bo6
	 Vn++JZU/G8U94dx/6EFBMHb7P6t1j5FUx0Tql2F8q80kH21i49fnYOU3ZWRlnpfL+DWuY
	 lBjSlFnpxIBN+mCjW+DPZieUs8TpKoiXEdGsSromyy+86ig7lK9255XzYcoTHL8d3Pqut
	 og5ckFrjpIx3O4FWTAQXifGq2dMmqj4piiQbVMV77g4Lk3qTEffTgwPl5YYqoVjYeYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIR1gVQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 42611606A339;
	Mon, 14 Dec 2026 02:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EIR1gVQA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4B0031F0156C;
	Mon, 14 Dec 2026 02:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214623;
	bh=ElVb5ZPumr4MgTRc0X6AoKJQaVfANQ4NFnhNgDbkWvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EIR1gVQAeXKyd9YbGUJZLiViCbANHmG5zzxclxKB8PgAitLcc6hrrnU/TUzImigo8
	 dz6jDlwwPxmw4VeplV82a/RsYYALq4zZ1aLGnL5F1KDAFTfHeo5LvysUIS+xB8J00h
	 EMpUPVf33XlijzHP8uaFrPOukk1WtuzYWeTjmOgu7Ofd1s8c10fmn9oIjx6fdyU0BM
	 f5cRI7AsJCuQI8eMPUjWo4WgoHwsnCtAUr1VGZ/53w6ReGRqsFE0J+gv54qXNV8hqk
	 vxrsEE1IlUr+Pn6580QD0L5eyNIiTVfBmpaFz5Nbh24sH4aRCWIPjE46IEEiDclFrE
	 IcaZ2o32LJHLw==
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
Subject: [PATCH v2 08/32] KEYS: trusted: Remove dead branch from tpm2_unseal_cmd
Date: Mon, 14 Dec 2026 04:13:55 +0200
Message-ID: <20261214021420.1799762-9-jarkko@kernel.org>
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
index fcac4ab80fa3..e0e9aed2689c 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -470,10 +470,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_header *head;
 	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 data_len;
-	int offset;
 	u8 *data;
 	int rc;
 
@@ -517,15 +515,9 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm_buf_append_u16(buf, private->blobauth_len);
 		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
 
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

