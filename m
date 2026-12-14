Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214703;
	b=Clu3rJ6a44tiJgdTbVA+R1bTy11I21B0rVc9pNOBMK2O4VF8A5ufz7tjjdtUJO1itAIE
	 qIxAPX7g1lR3zjc3g4lFMAXd2kqfA80xf0lTdVqm5Z+IW3pS3ZYplq8BF+h/xUSC3LXCP
	 HT3u7ZL/+Vpx/bRgEMWIGkkA8f7wcTrgD/VeZCvCoioTlf/ghvVYxti5szFm023/+XKNq
	 z6REM2A7foq48Z4oWZPIi851db+f5C/E6D6u7W2YOHgiSDtE8fO3Iu5P2lpsbhwtXJSWX
	 KeCLVZebggtCUcNQvElk1udqAYLbCZ6C/L8Cv9onFmA5a08tF0Cv55x32f8MzvjOiFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l1oYPgqan/XJtpXJH+t4S3dpR3dbysZjJGB/Sx3y32U=;
	b=4rYb0KgJ2r9b3Si+M6umDBgDnJdxdLjes29b4nWAeV2CFVxfnCpldNqfXbSj3KI+rjIk
	 +gs54zagHlLRR3FXMjmZFVW3+hddIo3uL5IwND9SQ9pb4UeVMNvMo45ntjGn4ZOfJKKBp
	 A/aUeHOpINKzNGExv7YakWvxsoYLfkbxs7irFtpwX/M1Q4CIKpFjNfyTAlgFX9UX8fof0
	 Uug1n51b2mIIDW4Fu2ZEd3cH74tHJwoN/VXJOyaUh8uapXpCNjjreNofUJ3BXqca8Shzm
	 VQzvgJXgVecb9V2S0AZXCtUVq5l0kKoks0NwM5Cm2gL2GtypQEDS/FWZeO8lY61Fihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXW5wRRO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 09252606A684;
	Mon, 14 Dec 2026 02:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXW5wRRO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5DC321F00936;
	Mon, 14 Dec 2026 02:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214702;
	bh=l1oYPgqan/XJtpXJH+t4S3dpR3dbysZjJGB/Sx3y32U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXW5wRROIBV92enie6w00bVpNx5UJTws1sw6IzJGRDmU1IN+/O/JVbZwz4HBB0LK5
	 hALNOuf1qxIdza18263FvTX8i5aUEBW886tW3iYPkT9cY4zRDGuSPuDv65ZA3JCLzW
	 h64RLrcQtwCURplrHQqLNVKbpCWsa9kkPsK1LreJ9HYre+IGv+hBPfSAQsT0agAPAb
	 A6OADXgb+WTbhFPbORotFQdd3TN5WCsouxeeOe+Y38dAfKVwPDqB95ujrDlHNq+zfJ
	 oEMvBDkMsfk91dD/LmwdmikNakfCh19YfksxDvl1pN9yJou+Rhs4ER71UJJcKiLrat
	 XPk1Qf27gwL6g==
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
Subject: [PATCH v2 29/32] KEYS: trusted: Support TPMKey PolicyOR branches
Date: Mon, 14 Dec 2026 04:14:16 +0200
Message-ID: <20261214021420.1799762-30-jarkko@kernel.org>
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

A PolicyOR digest alone does not tell the kernel which assertions to
execute. Follow the tpm2-library policy compiler: each branch starts
with PolicyRestart and the closing PolicyOR supplies the ordered list
of branch digests.

Verify each branch before replay and hash the concatenated digests
without their wire lengths. Skip the remaining alternatives after a
successful branch and try the next one only on an assertion mismatch.
Also accept a single path whose digest is in a PolicyOR list.

Allocate the branch stack for the root and at most one branch per
command. Keeping the digests on the kernel stack exceeds the default
frame size limit on i386 with Clang.

Link: https://github.com/jarkkojs/tpm2-library/tree/663d01da970c/crates/policy-language
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/tpm_command.h               |   4 +
 security/keys/trusted-keys/trusted_tpm2.c | 129 ++++++++++++++++++++--
 2 files changed, 126 insertions(+), 7 deletions(-)

diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 0a9f3e1ac8d0..a3e02703642d 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -200,11 +200,13 @@ enum tpm2_structures {
 enum tpm2_return_codes {
 	TPM2_RC_SUCCESS		= 0x0000,
 	TPM2_RC_HASH		= 0x0083, /* RC_FMT1 */
+	TPM2_RC_VALUE		= 0x0084,
 	TPM2_RC_HANDLE		= 0x008B,
 	TPM2_RC_INTEGRITY	= 0x009F,
 	TPM2_RC_INITIALIZE	= 0x0100, /* RC_VER1 */
 	TPM2_RC_FAILURE		= 0x0101,
 	TPM2_RC_DISABLED	= 0x0120,
+	TPM2_RC_POLICY		= 0x0126,
 	TPM2_RC_UPGRADE		= 0x012D,
 	TPM2_RC_COMMAND_CODE	= 0x0143,
 	TPM2_RC_TESTING		= 0x090A, /* RC_WARN */
@@ -235,6 +237,7 @@ enum tpm2_command_codes {
 	TPM2_CC_POLICY_COMMAND_CODE	= 0x016C,
 	TPM2_CC_POLICY_COUNTER_TIMER	= 0x016D,
 	TPM2_CC_POLICY_LOCALITY		= 0x016F,
+	TPM2_CC_POLICY_OR		= 0x0171,
 	TPM2_CC_READ_PUBLIC		= 0x0173,
 	TPM2_CC_START_AUTH_SESS		= 0x0176,
 	TPM2_CC_VERIFY_SIGNATURE	= 0x0177,
@@ -242,6 +245,7 @@ enum tpm2_command_codes {
 	TPM2_CC_GET_RANDOM		= 0x017B,
 	TPM2_CC_PCR_READ		= 0x017E,
 	TPM2_CC_POLICY_PCR		= 0x017F,
+	TPM2_CC_POLICY_RESTART		= 0x0180,
 	TPM2_CC_PCR_EXTEND		= 0x0182,
 	TPM2_CC_EVENT_SEQUENCE_COMPLETE	= 0x0185,
 	TPM2_CC_HASH_SEQUENCE_START	= 0x0186,
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index c5c565991582..64b0b551e244 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -98,6 +98,7 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 }
 
 #define TPM2_MAX_POLICY_COMMANDS	24
+#define TPM2_MAX_POLICY_BRANCHES	8
 #define TPM2_MAX_POLICY_PCR_BANKS	16
 #define TPM2_MAX_POLICY_PCR_SELECT	4
 
@@ -110,6 +111,7 @@ enum tpm2_policy_auth_mode {
 struct tpm2_policy_cmd {
 	u32 code;
 	u16 len;
+	u16 next;
 	const u8 *params;
 	const u8 *pcr_digest;
 };
@@ -122,6 +124,14 @@ struct tpm2_policy {
 	u8 locality;
 	struct tpm2_policy_cmd cmds[TPM2_MAX_POLICY_COMMANDS];
 };
+
+/* Each PolicyRestart opens a branch, and PolicyOR folds its children. */
+struct tpm2_policy_branch {
+	u8 digest[TPM2_MAX_DIGEST_SIZE];
+	unsigned int start;
+	bool populated;
+};
+
 struct tpm2_key_context {
 	u32 parent;
 	const u8 *pub;
@@ -253,13 +263,72 @@ static int tpm2_policy_step(struct tpm2_policy *policy,
 	return 0;
 }
 
+static int tpm2_policy_or(struct tpm2_policy *policy, unsigned int index,
+			  struct tpm2_policy_branch *stack, unsigned int *depth)
+{
+	static const u8 zero[TPM2_MAX_DIGEST_SIZE];
+	const struct tpm2_policy_cmd *cmd = &policy->cmds[index];
+	const u8 *p = cmd->params;
+	u16 size = policy->digest_size;
+	u16 alg = policy->hash_alg;
+	__be32 code = cpu_to_be32(cmd->code);
+	struct tpm2_policy_branch *parent;
+	union tcg_hash_ctx hash;
+	unsigned int count, i;
+	bool matched = false;
+
+	if (cmd->len < sizeof(u32))
+		return -EINVAL;
+	count = get_unaligned_be32(p);
+	p += sizeof(u32);
+	if (count < 2 || count > TPM2_MAX_POLICY_BRANCHES ||
+	    cmd->len != sizeof(u32) + count * (sizeof(u16) + size))
+		return -EINVAL;
+
+	/* A plain PolicyOR may also list digests for paths not in the file. */
+	if (*depth) {
+		if (count > *depth)
+			return -EINVAL;
+		*depth -= count;
+		if (stack[*depth].populated)
+			return -EINVAL;
+	}
+	parent = &stack[*depth];
+	tcg_hash_init(alg, &hash);
+	tcg_hash_update(alg, &hash, zero, size);
+	tcg_hash_update(alg, &hash, &code, sizeof(code));
+	for (i = 0; i < count; i++, p += size) {
+		if (get_unaligned_be16(p) != size)
+			return -EINVAL;
+		p += sizeof(u16);
+		if (parent->populated) {
+			if (!crypto_memneq(parent->digest, p, size))
+				matched = true;
+		} else {
+			struct tpm2_policy_branch *child = &parent[i + 1];
+
+			if (!child->populated || crypto_memneq(child->digest, p, size))
+				return -EINVAL;
+			/* A successful branch jumps over its remaining siblings. */
+			if (i)
+				policy->cmds[child->start - 1].next = index;
+		}
+		tcg_hash_update(alg, &hash, p, size);
+	}
+	if (parent->populated && !matched)
+		return -EINVAL;
+	tcg_hash_final(alg, &hash, parent->digest);
+	parent->populated = true;
+	return 0;
+}
+
 static int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 {
 	/* TPM2B size, type, nameAlg, objectAttributes, authPolicy size. */
 	const size_t auth_policy_offset = 4 * sizeof(u16) + sizeof(u32);
 	struct tpm2_policy *policy = ctx->policy;
-	u8 digest[TPM2_MAX_DIGEST_SIZE] = {};
-	unsigned int i;
+	struct tpm2_policy_branch *stack __free(kfree) = NULL;
+	unsigned int depth = 0, i;
 	int rc;
 
 	if (ctx->pub_len < auth_policy_offset || ctx->priv_len < sizeof(u16) ||
@@ -275,13 +344,41 @@ static int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 	    policy->digest_size || ctx->pub_len < auth_policy_offset + policy->digest_size)
 		return -EINVAL;
 
+	/* One root plus at most one new branch per command. */
+	stack = kzalloc_objs(*stack, policy->count + 1);
+	if (!stack)
+		return -ENOMEM;
+
 	for (i = 0; i < policy->count; i++) {
-		rc = tpm2_policy_step(policy, &policy->cmds[i], digest);
+		struct tpm2_policy_cmd *cmd = &policy->cmds[i];
+
+		cmd->next = i + 1;
+		switch (cmd->code) {
+		case TPM2_CC_POLICY_RESTART:
+			if (cmd->len)
+				return -EINVAL;
+			stack[++depth] = (struct tpm2_policy_branch){ .start = i };
+			continue;
+		case TPM2_CC_POLICY_OR:
+			if (!depth && !stack[0].populated)
+				return -EINVAL;
+			rc = tpm2_policy_or(policy, i, stack, &depth);
+			break;
+		default:
+			/* Keep authorization and locality common to all paths. */
+			if (depth && cmd->code != TPM2_CC_POLICY_PCR &&
+			    cmd->code != TPM2_CC_POLICY_COUNTER_TIMER)
+				return -EOPNOTSUPP;
+			rc = tpm2_policy_step(policy, cmd, stack[depth].digest);
+			stack[depth].populated = true;
+			break;
+		}
 		if (rc)
 			return rc;
 	}
 
-	if (crypto_memneq(digest, ctx->pub + auth_policy_offset, policy->digest_size))
+	if (depth || crypto_memneq(stack[0].digest, ctx->pub + auth_policy_offset,
+				   policy->digest_size))
 		return -EINVAL;
 
 	return 0;
@@ -787,7 +884,7 @@ static int tpm2_policy_replay(struct tpm_chip *chip, struct tpm_buf *buf,
 	unsigned int i;
 	int rc;
 
-	for (i = 0; i < policy->count; i++) {
+	for (i = 0; i < policy->count; ) {
 		const struct tpm2_policy_cmd *cmd = &policy->cmds[i];
 
 		tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, cmd->code);
@@ -799,8 +896,26 @@ static int tpm2_policy_replay(struct tpm_chip *chip, struct tpm_buf *buf,
 			tpm_buf_append_u16(buf, cmd->len - 2 * sizeof(u16));
 		}
 		tpm_buf_append(buf, cmd->params, cmd->len);
-		rc = tpm_transmit_cmd(chip, buf, 0, "replaying TPMKey policy");
-		if (rc)
+		rc = tpm_transmit_cmd(chip, buf, 0, NULL);
+		if (!rc) {
+			i = cmd->next;
+			continue;
+		}
+
+		/* Only a failed assertion can select an alternative branch. */
+		if (rc < 0)
+			return rc;
+		if (cmd->code == TPM2_CC_POLICY_PCR) {
+			if (tpm2_rc_value(rc) != TPM2_RC_VALUE)
+				return rc;
+		} else if (cmd->code != TPM2_CC_POLICY_COUNTER_TIMER ||
+			   rc != TPM2_RC_POLICY) {
+			return rc;
+		}
+		while (++i < policy->count &&
+		       policy->cmds[i].code != TPM2_CC_POLICY_RESTART)
+			;
+		if (i == policy->count)
 			return rc;
 	}
 
-- 
2.47.3

