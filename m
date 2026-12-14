Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214658;
	b=ierXdgAqSawye8vpaD7gbjbFnXsb9C+Fm38Qks0Vz0vK5JcJpa8fszdoehUSe0BjLSxY
	 /4n8xod+B1lB0RXAe1MQvtSH84YwN3Asx35bNKx6V9M6p9Bt5rCEfswybRUEBCYhH3zyS
	 OGihYiLmhmQvXYWcji+D4e5xGr89CUBxW6OlbQmeO2C67R44jZZvtBm41EnN8+sKfEwXC
	 aqMqQjLuy59WTjvD6JjGR+PbnS7JPdxtHhfEEwKcX48Q7mLFquFjUX0pOZ7z/A1WdB46G
	 tg1fpguxBVXqNpaVvOl7VsOgFT/XztqpsMXoda+ZiMJ4gwA+40NNbaLiP3EnfXdYamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GT8XgA3fX+cQe6N/2wk53NtsnIIISyNFJhjswjV0ygA=;
	b=pjCQXjDIh3EOdswCCsd+sLsHOAG2cOM4cBi6wkFcC0FKVKjUIskUEoYAv/ke5bWOchQv
	 3tNo9c5Vct4kirs3Bj8bPBdzLLSbZ2LlUenIRgaIFrhQQ0bPCZKqxpjfcQ7nt6nHRmaFA
	 MjDv9DrnNeWGgiOasDIbXWHlCusVgUfLCl6FgZkfQUHMOes2kxUV5DZo6ur65T21gBonk
	 rQMvmlyGoeONHspDnSqKiLugWEtrk6iUOefWVqYwx7PKdXvWsAVP5J9Q38i1UrRLh3oE2
	 6olquUuGxnivWEyCURc/43vHHXbY3C7CP21TlVXQD1weekTRA1n84H1OckLq/Cxfg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1WM26w2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3735C606A6A8;
	Mon, 14 Dec 2026 02:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1WM26w2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7DA8F1F01570;
	Mon, 14 Dec 2026 02:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214658;
	bh=GT8XgA3fX+cQe6N/2wk53NtsnIIISyNFJhjswjV0ygA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e1WM26w2yEplfV4MHB1/AeyLiSiMXqnJY9kp3XvLs1OGgiSZ/AsnBqsO5WK+LnSNS
	 XxcYCQekCcEkZvnHG5Yu3JQz7NzkGESY6aT/bp00LA3Mgw/ErUFf8pJpGv/4egOxbf
	 KIelpAT/ugCIzHlvYLP64aUqrIzxsa8xmQDzuJu+zOWM3dt4lmx58bP5OgbLM1DUh8
	 NQeqh0B6eq29aR30yywdm3/IJxQELuzwyxBlLGv3Rlg/IXwh7OjAJtcpf2ceEVSiJD
	 TRqKGeMUcNY4KpO/SEZmWK/rYAaZ4qKhepWQBuao0eItxjvvbFoeaOqtnS9r0PcTQc
	 FS4PjHftcsHQw==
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
Subject: [PATCH v2 17/32] tpm: Allow persistent hierarchies in tpm2_create_primary()
Date: Mon, 14 Dec 2026 04:14:04 +0200
Message-ID: <20261214021420.1799762-18-jarkko@kernel.org>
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

TPMKey hierarchy parents use the TCG H-2 P-256 storage primary. Its
name differs from the NULL primary even though the templates match.
Restrict the cached name check and the update of the cached point to
TPM2_RH_NULL.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-3.1.8
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-sessions.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 030994ae73b2..3406c34fcce1 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1125,10 +1125,11 @@ int tpm2_sessions_init(struct tpm_chip *chip)
 	return rc;
 }
 #endif /* CONFIG_TCG_TPM2_HMAC */
+
 /*
- * A mask containing the object attributes for the kernel held null primary key
- * used in HMAC encryption. For more information on specific attributes look up
- * to "8.3 TPMA_OBJECT (Object Attributes)".
+ * A mask containing the object attributes for the TCG mandated H-2 ECC P-256
+ * primary storage key template. For more information on specific attributes
+ * look up "8.3 TPMA_OBJECT (Object Attributes)".
  */
 #define TPM2_OA_NULL_KEY ( \
 	TPM2_OA_NO_DA | \
@@ -1334,14 +1335,16 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 	}
 
 #ifdef CONFIG_TCG_TPM2_HMAC
-	if (name == chip->null_key_name) {
-		memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
-		memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
-	} else if (memcmp(chip->null_key_name, resp_name,
-			  sizeof(resp_name)) != 0) {
-		dev_err(&chip->dev,
-			"NULL Seed name comparison failed\n");
-		goto err_inval;
+	if (hierarchy == TPM2_RH_NULL) {
+		if (name == chip->null_key_name) {
+			memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
+			memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
+		} else if (memcmp(chip->null_key_name, resp_name,
+				  sizeof(resp_name)) != 0) {
+			dev_err(&chip->dev,
+				"NULL Seed name comparison failed\n");
+			goto err_inval;
+		}
 	}
 #endif
 
@@ -1460,7 +1463,7 @@ int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle,
 	tpm_buf_append_u32(buf, 0);
 
 	rc = tpm_transmit_cmd(chip, buf, 0,
-			      "attempting to create NULL primary");
+			      "attempting to create primary key");
 
 	if (rc == TPM2_RC_SUCCESS)
 		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
-- 
2.47.3

