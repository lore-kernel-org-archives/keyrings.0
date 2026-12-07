Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661420;
	b=Nit0NQvqNAf7vS16XF8+yrTxLcMq5kNkoJnvcd+prP9CReSWPSJvlIZE6DLmUR2MNA+Z
	 69t9Ar9nAiqdH6PsvreCWvc9X2Ya6f8MhoFamYRf+PT82f/mlQjANN7IsemwXFZ2NFIhg
	 VLsqwcp9YS87qPaWgbnb8wP5UKA0UOH3qeJSSFM05wI+v1/7gJ0B+q4CfqliAOpg9OuzF
	 1eRUPJj2CEqlxcVj+EBnUmFfVYcjDcNes7Je3d97NfDwrwJV0uh5vz0I/Uqq0Ebtd2Q+L
	 jcEhFVx4LBFvGI1iJxZXdXLjetzwa7dBqC0PJDzcfqNrWYshzjfHwFjBQkOqvzNdQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mm2Tqto9McElfzqn732/aCmcc9RxKymxMorNULcnDqk=;
	b=iHbcdReS3c3NQL+M5nVeebxLvZQbhwsagaL4Q/xSWWGxrar3/5hq7z1+KVHPuXffIlqP
	 3jRCPJN/PB0qaM84HB31PSu85d60dhQcR07sqFc6n820EYYLscrdpjk6Y+kiIsXdfNDAw
	 1LjrKFQLhteELARS5cVOZyMi0Z32oNeDuB10kpt3BzREZ4R+1EskrYk1XfQpJJi4+jrlZ
	 WqHqPTMuTFwIXZBiW7wdOa2wBjRJXnI5+MsFPzzPTMLpN6Qdfsn4VdEAIvj/yz9O3ZyGY
	 n1GJPt+RibKt2icwd6QS1u7y8hER5NqT5qUaoDS4hrkpct36ivBgxnnSU8g1DvmfV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE99MLQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2C48C606A339;
	Mon,  7 Dec 2026 16:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE99MLQQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 711721F00A07;
	Mon,  7 Dec 2026 16:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661420;
	bh=mm2Tqto9McElfzqn732/aCmcc9RxKymxMorNULcnDqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eE99MLQQc6fsWdGzS4V44mGguH3UvBPCYlYPU4sXby7dQ11qQi16RZxip3IzuhIkL
	 VjDMMN3a23Nu3VlZ2GWgHywLchKO7eOkKoowL6l2arZqi5lObi49bul0qMFxwVeNYe
	 leAd1q2mRiTISw1m7S4eiWo+iOzRxGu3zs2Ia7DCstEL8cOL+w5t8RHbsN2dL/cebU
	 2udrzGx461OCANKLu9AEBWx/kYm2gEoYoCaeovc0F8gIoOuapDzZalidlv+gLVO0e/
	 dwnTbhLesdQvFTBGKR0TOhA7H+cNdsoqtQ+RwZUvSHrJ7f5ahiSL1WCtojjT0P+yM8
	 r+oniTNJJiurA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Gary Guo <gary@garyguo.net>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: [PATCH 13/14] KEYS: trusted: Replay embedded TPMKey policies on unseal
Date: Mon,  7 Dec 2026 18:35:53 +0200
Message-ID: <20261207163555.1045690-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207163555.1045690-1-jarkko@kernel.org>
References: <20261207163555.1045690-1-jarkko@kernel.org>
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
with it.

Verify the policy before taking TPM operations:

1. Replay it in a kernel-owned session.
2. Flush that session on all exit paths.

Use a separate response encryption session for policies that do not
authenticate the object authValue. Reject updates of policy-bearing keys
because the trusted key encoder cannot preserve the policy.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/keys/trusted-type.h               |   1 +
 security/keys/trusted-keys/trusted_core.c |   2 +
 security/keys/trusted-keys/trusted_tpm2.c | 197 ++++++++++++----------
 3 files changed, 113 insertions(+), 87 deletions(-)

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
index fae89855e7a3..85f30d354296 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -252,11 +252,11 @@ static int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 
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
 
@@ -265,13 +265,12 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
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
@@ -630,6 +629,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
  * @chip: TPM chip to use
  * @payload: the key data in clear and encrypted form
  * @options: authentication values and other options
+ * @blob: marshalled TPM2B_PRIVATE and TPM2B_PUBLIC
+ * @blob_len: length of the marshalled blob
  * @blob_handle: returned blob handle
  *
  * Return: 0 on success.
@@ -640,38 +641,20 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 static int tpm2_load_cmd(struct tpm_chip *chip,
 			 struct trusted_key_payload *payload,
 			 struct trusted_key_options *options,
-			 u32 *blob_handle)
+			 const u8 *blob, unsigned int blob_len, u32 *blob_handle)
 {
-	u8 *blob_ref __free(kfree) = NULL;
 	struct trusted_key_tpm *private = options->private;
 	u8 parent_name[TPM2_MAX_NAME_SIZE];
 	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 parent_name_size;
 	unsigned int private_len;
 	unsigned int public_len;
-	unsigned int blob_len;
 	u32 parent_handle;
 	bool flush_parent;
-	u8 *blob, *pub;
+	const u8 *pub;
 	int rc;
 	u32 attrs;
 
-	rc = tpm2_key_decode(payload, options, &blob, &blob_len);
-	if (rc) {
-		if (rc != -EBADMSG ||
-		    (payload->blob_len &&
-		     payload->blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)))
-			return rc;
-
-		/* old form */
-		blob = payload->blob;
-		blob_len = payload->blob_len;
-		payload->old_format = 1;
-	} else {
-		/* Bind for cleanup: */
-		blob_ref = blob;
-	}
-
 	/* new format carries keyhandle but old format doesn't */
 	if (!private->keyhandle)
 		return -EINVAL;
@@ -761,12 +744,32 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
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
@@ -776,64 +779,73 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   struct trusted_key_payload *payload,
 			   struct trusted_key_options *options,
-			   u32 blob_handle)
+			   const struct tpm2_policy *policy, u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
+	bool auth_value = policy->auth_mode == TPM2_POLICY_AUTH_VALUE;
+	u32 policy_handle = private->policyhandle;
+	struct tpm_buf *buf __free(kfree_sensitive) = NULL;
+	unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
 	u8 blob_name[TPM2_MAX_NAME_SIZE];
-	struct tpm_buf *buf __free(kfree) = NULL;
-	unsigned int data_len;
-	u16 blob_name_size = 0;
+	off_t offset = TPM_HEADER_SIZE;
+	u16 blob_name_size = 0, data_len;
+	u32 param_len;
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
+		rc = tpm2_start_policy_session(chip, auth_value, &policy_handle);
+		if (rc)
+			return rc;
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
-		return rc;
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
@@ -841,39 +853,37 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
 	if (rc)
-		return rc;
+		goto out_session;
 
 	rc = tpm_transmit_cmd(chip, buf, 6, "unsealing");
 	rc = tpm_buf_check_hmac_response(chip, buf, rc);
+out_session:
+	if (auth_value)
+		tpm2_end_auth_session(chip);
+	else if (policy->count)
+		tpm2_flush_context(chip, policy_handle);
+	if (rc)
+		return tpm_ret_to_err(rc);
 
-	if (!rc) {
-		unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
-
-		data_len = be16_to_cpup(
-			(__be16 *)&buf->data[TPM_HEADER_SIZE + 4]);
-		if (data_len < min_len || data_len > MAX_KEY_SIZE)
-			return -EFAULT;
-
-		if (tpm_buf_length(buf) < TPM_HEADER_SIZE + 6 + data_len)
-			return -EFAULT;
-		data = &buf->data[TPM_HEADER_SIZE + 6];
-
-		if (payload->old_format) {
-			/* migratable flag is at the end of the key */
-			memcpy(payload->key, data, data_len - 1);
-			payload->key_len = data_len - 1;
-			payload->migratable = data[data_len - 1];
-		} else {
-			/*
-			 * migratable flag already collected from key
-			 * attributes
-			 */
-			memcpy(payload->key, data, data_len);
-			payload->key_len = data_len;
-		}
+	if (get_unaligned_be16(buf->data) != TPM2_ST_SESSIONS ||
+	    !tpm_buf_read_u32(buf, &offset, &param_len) ||
+	    !tpm_buf_read_u16(buf, &offset, &data_len) ||
+	    data_len < min_len || data_len > MAX_KEY_SIZE ||
+	    param_len != sizeof(data_len) + data_len ||
+	    offset + data_len > tpm_buf_length(buf))
+		return -EFAULT;
+
+	data = &buf->data[offset];
+	if (payload->old_format) {
+		/* The migratable flag is at the end of the legacy payload. */
+		data_len--;
+		payload->migratable = data[data_len];
 	}
+	memcpy(payload->key, data, data_len);
+	payload->key_len = data_len;
+	payload->has_policy = policy->count != 0;
 
-	return tpm_ret_to_err(rc);
+	return 0;
 }
 
 /**
@@ -889,18 +899,31 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
 			struct trusted_key_options *options)
 {
+	u8 *decoded __free(kfree) = NULL;
+	const u8 *blob = payload->blob;
+	unsigned int blob_len = payload->blob_len;
+	struct tpm2_policy policy = {};
 	u32 blob_handle;
 	int rc;
 
+	if (blob_len && blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)) {
+		rc = tpm2_key_decode(payload, options, &policy, &decoded, &blob_len);
+		if (rc)
+			return rc;
+		blob = decoded;
+	} else {
+		payload->old_format = 1;
+	}
+
 	rc = tpm_try_get_ops(chip);
 	if (rc)
 		return rc;
 
-	rc = tpm2_load_cmd(chip, payload, options, &blob_handle);
+	rc = tpm2_load_cmd(chip, payload, options, blob, blob_len, &blob_handle);
 	if (rc)
 		goto out;
 
-	rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
+	rc = tpm2_unseal_cmd(chip, payload, options, &policy, blob_handle);
 	tpm2_flush_context(chip, blob_handle);
 
 out:
-- 
2.47.3

