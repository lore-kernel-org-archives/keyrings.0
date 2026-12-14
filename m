Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214696;
	b=wDsETe4WbPJoYr/rLqwGBDpPwfpn6wdouiCmdWsnCYhz/zKWYyYGQi2Ytx0/XLHwwzRP
	 krr48yHcumY7pR+VCCH2LmY1S8nrEpNql52vFruOIPvN6zT4UsOfDKFnBPo9jwxEMinL4
	 CwLEqehC75MORHI+rteML2GgFJEwjgE6dZAQlpKmFi802QxgWfjpE/KsLqAkT33U7J6PN
	 D4VF15EFJQX6agjmLOGkc5AM6ZVEjP0xxBqGIky1pX4dpDZ8v/B1UdpIcfcPo/P4keJAg
	 SBa5bLtdlld5tPX6x5YxP6imuh87ZNJLkocCSJ6m4hYYwxFul+D7kcIaL65G2A1FpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sUye6q2+cWiH7sowZwQ6iMGLSREXTSWVnG0VyqzpAQI=;
	b=WoGffn1nGEhC45gqYEgR7krJRM/daOYAoF4q7zwKCXijWe/n+q2H9lVmLZyVQJ2YzX7n
	 ajKidiwPvdgf/kPM1lk2OIah+Mb3f3yUE61CSqLINKGgjJhSad+zhvzIpPlI71CosWIHn
	 rEQVDb+/sonFgFT7dxVk1PQpZS5F2aAxeHUgPAfkTG22bz7GxtiqeGZptLiZuk8hd+BNq
	 2ZlGiyd8geKTqoTgH2gAGZN++qW33YPrIwReD3J4VqTdikjkwFKfzIIfto0cIFT/q7ibp
	 JTf2VFRQP2TUe6wzHSgXGm+GPucKvJNYqJ6wNiU+yNw514TFvtVPiMgLF7NCDfhCWcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxALkesc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2823660A261F;
	Mon, 14 Dec 2026 02:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SxALkesc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3689F1F00936;
	Mon, 14 Dec 2026 02:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214695;
	bh=sUye6q2+cWiH7sowZwQ6iMGLSREXTSWVnG0VyqzpAQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SxALkesceX3r9wa0dVZNSGBkKBtf013atYiIM9kiFP0lEi260hTyD8nsQV8Rq/wBT
	 MuAfiSXypleM8vYubKf6AfuJ5GmPkFgro18v1QD1JHDq9O0idfW9Pq/KoHUksLQ1Oh
	 47tfkghowlEwU6UEGOQy/uY78gRKiAHnxq6E723i0FKEvDpN7HliGTCBqjKgM+QRy6
	 4pRHuBd3bxRuoflx/hD+Z8KyGAeut6Pd37pTixFcJW1dO+D02egFuTaAodZZJusdOK
	 SFK7DQhAAm+Cg8ZJ8GDRo29vCJ2HgEwMd0NpMKhaylx/7yLZx1xfHN0IbDgXxF5wz9
	 4Afuzr9OJ9YEQ==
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
Subject: [PATCH v2 27/32] KEYS: trusted: Replay embedded TPMKey policies on unseal
Date: Mon, 14 Dec 2026 04:14:14 +0200
Message-ID: <20261214021420.1799762-28-jarkko@kernel.org>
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

The TPMKey decoder verifies policy metadata but cannot authorize Unseal
with it. Replay the verified policy in a kernel-owned session and flush
the session on all exit paths.

Marshal PCR and counter/timer parameters as in James Bottomley's sealed
key series. Use a separate response encryption session for policies that
do not authenticate the object authValue. Reject updates of policy-bearing
keys because the trusted key encoder cannot preserve the policy.

Link: https://lore.kernel.org/r/20240524130459.21510-1-James.Bottomley@HansenPartnership.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/keys/trusted-type.h               |   1 +
 security/keys/trusted-keys/trusted_core.c |   2 +
 security/keys/trusted-keys/trusted_tpm2.c | 116 +++++++++++++++-------
 3 files changed, 81 insertions(+), 38 deletions(-)

diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
index 3db61b57cf73..13519b2967af 100644
--- a/include/keys/trusted-type.h
+++ b/include/keys/trusted-type.h
@@ -35,6 +35,7 @@ struct trusted_key_payload {
 	unsigned char old_format;
 	unsigned char key[MAX_KEY_SIZE + 1];
 	unsigned char blob[MAX_BLOB_SIZE];
+	bool has_policy;
 };
 
 struct trusted_key_options {
diff --git a/security/keys/trusted-keys/trusted_core.c b/security/keys/trusted-keys/trusted_core.c
index 27756fc906b9..5603718526db 100644
--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -249,6 +249,8 @@ static int trusted_update(struct key *key, struct key_preparsed_payload *prep)
 	if (key_is_negative(key))
 		return -ENOKEY;
 	p = key->payload.data[0];
+	if (p->has_policy)
+		return -EOPNOTSUPP;
 	if (!p->migratable)
 		return -EPERM;
 	if (datalen == 0 || datalen > 32767 || !prep->data)
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 288e14a38c69..ba667df6b11c 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -289,11 +289,11 @@ static int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 
 static int tpm2_key_decode(struct trusted_key_payload *payload,
 			   struct trusted_key_options *options,
-			   u8 **buf, unsigned int *blob_len)
+			   struct tpm2_policy *policy, u8 **buf,
+			   unsigned int *blob_len)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm2_policy policy = {};
-	struct tpm2_key_context ctx = { .policy = &policy };
+	struct tpm2_key_context ctx = { .policy = policy };
 	u8 *blob;
 	int ret;
 
@@ -302,13 +302,12 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	if (ret < 0)
 		return ret;
 
-	if (policy.count) {
+	if (policy->count) {
 		if (private->policyhandle)
 			return -EINVAL;
 		ret = tpm2_policy_verify(&ctx);
 		if (ret)
 			return ret;
-		return -EOPNOTSUPP;
 	}
 
 	if (ctx.priv_len + ctx.pub_len > MAX_BLOB_SIZE)
@@ -782,12 +781,38 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	return tpm_ret_to_err(rc);
 }
 
+static int tpm2_policy_replay(struct tpm_chip *chip, struct tpm_buf *buf,
+			      const struct tpm2_policy *policy, u32 handle)
+{
+	unsigned int i;
+	int rc;
+
+	for (i = 0; i < policy->count; i++) {
+		const struct tpm2_policy_cmd *cmd = &policy->cmds[i];
+
+		tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, cmd->code);
+		tpm_buf_append_u32(buf, handle);
+		if (cmd->code == TPM2_CC_POLICY_PCR) {
+			tpm_buf_append_u16(buf, policy->digest_size);
+			tpm_buf_append(buf, cmd->pcr_digest, policy->digest_size);
+		} else if (cmd->code == TPM2_CC_POLICY_COUNTER_TIMER) {
+			tpm_buf_append_u16(buf, cmd->len - 2 * sizeof(u16));
+		}
+		tpm_buf_append(buf, cmd->params, cmd->len);
+		rc = tpm_transmit_cmd(chip, buf, 0, "replaying TPMKey policy");
+		if (rc)
+			return rc;
+	}
+
+	return 0;
+}
 /**
  * tpm2_unseal_cmd() - execute a TPM2_Unseal command
  *
  * @chip: TPM chip to use
  * @payload: the key data in clear and encrypted form
  * @options: authentication values and other options
+ * @policy: verified TPMKey policy, if present
  * @blob_handle: blob handle
  *
  * Return: 0 on success
@@ -797,9 +822,11 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   struct trusted_key_payload *payload,
 			   struct trusted_key_options *options,
-			   u32 blob_handle)
+			   const struct tpm2_policy *policy, u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
+	bool auth_value = policy->auth_mode == TPM2_POLICY_AUTH_VALUE;
+	u32 policy_handle = private->policyhandle;
 	struct tpm_buf *buf;
 	unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
@@ -809,54 +836,60 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	u8 *data;
 	int rc;
 
-	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC) || auth_value) {
 		rc = tpm2_read_public(chip, blob_handle, blob_name);
 		if (rc < 0)
 			return rc;
 		blob_name_size = rc;
 	}
 
-	rc = tpm2_start_auth_session(chip);
-	if (rc)
-		return rc;
-
 	buf = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!buf) {
-		tpm2_end_auth_session(chip);
+	if (!buf)
 		return -ENOMEM;
+	tpm_buf_init(buf, TPM_BUFSIZE);
+
+	if (policy->count) {
+		rc = tpm2_start_policy_session(chip, auth_value, policy->hash_alg,
+					       &policy_handle);
+		if (rc)
+			goto out_free;
+		rc = tpm2_policy_replay(chip, buf, policy, policy_handle);
+		if (rc)
+			goto out_session;
 	}
 
-	tpm_buf_init(buf, TPM_BUFSIZE);
-	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
+	if (!auth_value) {
+		rc = tpm2_start_auth_session(chip);
+		if (rc)
+			goto out_session;
+	}
 
+	tpm_buf_reset(buf, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
 	rc = tpm_buf_append_name(chip, buf, blob_handle, blob_name,
 				 blob_name_size);
 	if (rc)
-		goto out_free;
+		goto out_session;
 
-	if (!private->policyhandle) {
-		tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
-					    private->blobauth,
+	if (auth_value || !policy_handle) {
+		u8 attrs = IS_ENABLED(CONFIG_TCG_TPM2_HMAC) ? TPM2_SA_ENCRYPT : 0;
+
+		tpm_buf_append_hmac_session(chip, buf, attrs, private->blobauth,
 					    private->blobauth_len);
 	} else {
-		/*
-		 * FIXME: The policy session was generated outside the
-		 * kernel so we don't known the nonce and thus can't
-		 * calculate a HMAC on it.  Therefore, the user can
-		 * only really use TPM2_PolicyPassword and we must
-		 * send down the plain text password, which could be
-		 * intercepted.  We can still encrypt the returned
-		 * key, but that's small comfort since the interposer
-		 * could repeat our actions with the exfiltrated
-		 * password.
-		 */
-		tpm_buf_append_u32(buf, 9 + private->blobauth_len);
-		tpm_buf_append_u32(buf, private->policyhandle);
+		unsigned int len = 0;
+
+		/* External sessions can use PolicyPassword as before. */
+		if (!policy->count || policy->auth_mode == TPM2_POLICY_AUTH_PASSWORD)
+			len = private->blobauth_len;
+
+		tpm_buf_append_u32(buf, 9 + len);
+		tpm_buf_append_u32(buf, policy_handle);
 		tpm_buf_append_u16(buf, 0);
-		tpm_buf_append_u8(buf, 0);
-		tpm_buf_append_u16(buf, private->blobauth_len);
-		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
+		tpm_buf_append_u8(buf, policy->count ? TPM2_SA_CONTINUE_SESSION : 0);
+		tpm_buf_append_u16(buf, len);
+		tpm_buf_append(buf, private->blobauth, len);
 
+		/* Keep the response encryption key independent of the authValue. */
 		if (tpm2_chip_auth(chip))
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
@@ -864,10 +897,15 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
 	if (rc)
-		goto out_free;
+		goto out_session;
 
 	rc = tpm_transmit_cmd(chip, buf, 6, "unsealing");
 	rc = tpm_buf_check_hmac_response(chip, buf, rc);
+out_session:
+	if (auth_value)
+		tpm2_end_auth_session(chip);
+	else if (policy->count)
+		tpm2_flush_context(chip, policy_handle);
 	if (rc)
 		goto out_free;
 
@@ -889,6 +927,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	}
 	memcpy(payload->key, data, data_len);
 	payload->key_len = data_len;
+	payload->has_policy = policy->count != 0;
 
 out_free:
 	kfree_sensitive(buf);
@@ -911,11 +950,12 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 	u8 *decoded __free(kfree) = NULL;
 	const u8 *blob = payload->blob;
 	unsigned int blob_len = payload->blob_len;
+	struct tpm2_policy policy = {};
 	u32 blob_handle;
 	int rc;
 
 	if (blob_len && blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)) {
-		rc = tpm2_key_decode(payload, options, &decoded, &blob_len);
+		rc = tpm2_key_decode(payload, options, &policy, &decoded, &blob_len);
 		if (rc)
 			return rc;
 		blob = decoded;
@@ -929,7 +969,7 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 
 	rc = tpm2_load_cmd(chip, payload, options, blob, blob_len, &blob_handle);
 	if (!rc) {
-		rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
+		rc = tpm2_unseal_cmd(chip, payload, options, &policy, blob_handle);
 		tpm2_flush_context(chip, blob_handle);
 	}
 	tpm_put_ops(chip);
-- 
2.47.3

