Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214631;
	b=cYCsuj/UqVMqB8YfZJdI0TriWw2vgq/OY/oC0aipKly3wUE/WXrAA6voTUvHv64WsKVr
	 gkGQl8mOG6Wo3bTp84E5UB4Md5honjWrwfJEDOPA3SmTg6s9TT7vvu/bvEn71rzvnag1n
	 pY9oKCLKB/yE6PWgComscSlrhUv6Gz1cCIDUDaoDX6VGJRPsq1TX2U7rVpHM22zWBfn7C
	 6WRK4gajKQNR1onNeqFeoF0CCWzOvGnofxtoKVWlbUEx491LR2lwVCBHLqxSikgNf2vLq
	 R1MG4SACC+f8hqqz66sGChUpjYklf9KUZkMamFGRcVogiFhAzVv7+PRa9AmzFU0I9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RD2PUB7nJIT7hkp3o6Ha43Mi0XnSA5aOVkgrZTu64hE=;
	b=A0JiCtL/uXM+a5hijMB2D2aZgqAbnmOwj9IuV7NploFN5nSs3IHmkncEeI42htpA3vvj
	 EqJDKdhx8huMchurTYWN2YsRghqWXII9dfQ0OGo+0sxtjpuHps1mxdZFnpTukjMRYJ3lq
	 orQBHL7TUDfhEPxyin8LUoINS/rCHtxs6QHKb68nmEFz8C+TdVGHVjRDLx8ItEfEImnv2
	 8i8gIolyanOUR+kqm0LyzUsixVqXyukM0lhRcyoBrhDts2KwWVsLllJXUIKQATcVuwCN9
	 JYEWHl4yzCkK8qIReMDENYKXjUauZOm4+RsV56ugoELtv7A4FMeOo6FF3lnxlJgON0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz2W5NMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C2B7C606A32E;
	Mon, 14 Dec 2026 02:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz2W5NMp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D2ACE1F00936;
	Mon, 14 Dec 2026 02:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214631;
	bh=RD2PUB7nJIT7hkp3o6Ha43Mi0XnSA5aOVkgrZTu64hE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gz2W5NMpGAq75UZCh7RxBOt87XeyVnnq+uItG+N2fTy4Tm74pNqUD1UpDCoWgwaN0
	 31j/Q7BIVwRXw0JlZI+qdW2KKVTwDm9UOCIV5CiKK2INLvIPtwUNYSy7bhiKog2ip3
	 cP+1AC+j4cfjbc3faJALcNTUskiajI1DE3KrccoN5wbHLdR4vB6VbIX28O1p3aw5Ns
	 LUnKtXHqdQeGl97fxc4hPsb0BcRp1gnKkKy0hca+GRLwR2IRJaqYaPP+GG82EpQwjL
	 wmu8pXqxhpzud75uWaNF0kr/F+mYMcDoxDU29zuyteTnXCmWpQLkM1VYTFvWulBrcr
	 MWY0Qaam0aUlA==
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
Subject: [PATCH v2 10/32] tpm2-sessions: Export tpm2_read_public()
Date: Mon, 14 Dec 2026 04:13:57 +0200
Message-ID: <20261214021420.1799762-11-jarkko@kernel.org>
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

Trusted keys need the object name before starting an authorization
session. Expose the name lookup and return non-object handles in big
endian order, as required for the command parameter hash.

TPM2_ReadPublic rejects NV indices with TPM_RC_VALUE. Select
TPM2_NV_ReadPublic for those handles. Both responses place the name
immediately after the sized public area.

Fixes: d0a25bb961e6 ("tpm: Add HMAC session name/handle append")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 22 +++++++++++++++++-----
 include/linux/tpm.h              |  8 ++++++++
 include/linux/tpm_command.h      |  1 +
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 4d1e92a541b9..ea0b828c5f54 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -163,7 +163,17 @@ static int name_size(const u8 *name)
 	}
 }
 
-static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
+/**
+ * tpm2_read_public() - Resolve TPM name for a handle
+ * @chip:	TPM chip to use.
+ * @handle:	TPM handle.
+ * @name:	Buffer for returning the name blob. Must have a capacity of at
+ *		least %TPM2_MAX_NAME_SIZE bytes.
+ *
+ * Context: Sleepable context with chip operations held via tpm_try_get_ops().
+ * Return: Size of the TPM name on success or a negative errno.
+ */
+int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 {
 	u32 mso = tpm2_handle_mso(handle);
 	off_t offset = TPM_HEADER_SIZE;
@@ -172,7 +182,7 @@ static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 
 	if (mso != TPM2_MSO_PERSISTENT && mso != TPM2_MSO_VOLATILE &&
 	    mso != TPM2_MSO_NVRAM) {
-		memcpy(name, &handle, sizeof(u32));
+		put_unaligned_be32(handle, name);
 		return sizeof(u32);
 	}
 
@@ -181,14 +191,15 @@ static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 		return -ENOMEM;
 
 	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_READ_PUBLIC);
+	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, mso == TPM2_MSO_NVRAM ?
+		      TPM2_CC_NV_READ_PUBLIC : TPM2_CC_READ_PUBLIC);
 	tpm_buf_append_u32(buf, handle);
 
-	rc = tpm_transmit_cmd(chip, buf, 0, "TPM2_ReadPublic");
+	rc = tpm_transmit_cmd(chip, buf, 0, "reading the public area");
 	if (rc)
 		return tpm_ret_to_err(rc);
 
-	/* Skip TPMT_PUBLIC: */
+	/* Both responses start with a sized public area followed by the name. */
 	rc = tpm_buf_read_u16(buf, &offset);
 	offset += rc;
 
@@ -213,6 +224,7 @@ static int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	memcpy(name, &buf->data[offset], rc);
 	return name_size_alg;
 }
+EXPORT_SYMBOL_GPL(tpm2_read_public);
 #endif /* CONFIG_TCG_TPM2_HMAC */
 
 /**
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 84c8fe226235..94d6b2742cc5 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -314,6 +314,7 @@ int tpm_buf_fill_hmac_session(struct tpm_chip *chip, struct tpm_buf *buf);
 int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
 				int rc);
 void tpm2_end_auth_session(struct tpm_chip *chip);
+int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name);
 #else
 #include <linux/unaligned.h>
 
@@ -337,6 +338,13 @@ static inline int tpm_buf_check_hmac_response(struct tpm_chip *chip,
 {
 	return rc;
 }
+
+static inline int tpm2_read_public(struct tpm_chip *chip, u32 handle,
+				   void *name)
+{
+	put_unaligned_be32(handle, name);
+	return sizeof(u32);
+}
 #endif	/* CONFIG_TCG_TPM2_HMAC */
 
 #endif
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 1bd49987dcf4..4bb94c3ba5bd 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -230,6 +230,7 @@ enum tpm2_command_codes {
 	TPM2_CC_CONTEXT_LOAD		= 0x0161,
 	TPM2_CC_CONTEXT_SAVE		= 0x0162,
 	TPM2_CC_FLUSH_CONTEXT		= 0x0165,
+	TPM2_CC_NV_READ_PUBLIC		= 0x0169,
 	TPM2_CC_READ_PUBLIC		= 0x0173,
 	TPM2_CC_START_AUTH_SESS		= 0x0176,
 	TPM2_CC_VERIFY_SIGNATURE	= 0x0177,
-- 
2.47.3

