Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214685;
	b=kJa2V7hokYJ5THbJAxSfAkjsqQwKfXFTCRjDe3t54jFNrpJytzoCTvlqIS39pOuoG0Jp
	 I/Y9gZzB/Cn4dcoEcaXtybKcjxmau9VCuh3dv9+c8JKv9HMEGc2XTKiHBsL1x3uE2x61o
	 ytKqSFvDDAixc0E5X4PIthEKB1lvrCtg4iDREvTJmj3AV6bLWnwMgW7WVVT6K2C3BIbQr
	 3SCzb5KfuDVeU2O7++2KIa2/VSKERaA0qQ1G5hVUUnF+tR68+qC8er8oI4DIHuclNYioe
	 zXVK/77KqtGWVNhI08zmAF0TbApuQJvR3sz1cPIOWUCvKSo2HW3obTI5rjiM7tGJcrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CFOq/d5UW0PYblcDIQxyr+05tTpMWcl5rN/yqprZj6c=;
	b=a3e5vRVAMnA5zrak30AsprzbP3t/ksYzlEZNgU7Cg0njMGAN6E66x1SYMpnFHqVmp7VA
	 OP7ex34Ucm9tQuSieBjiRBt8K/I8Dwt/1jODwb7ioRvFifDoOYL9Mg9iJCJT8HNMAYXLx
	 BrnzHffGPGCMabGTJDS8WEBPZ2Cb55YKafU2J3VLRUMuMLD1zAIl4MgSDeQITieAIDiPA
	 0lLHjjCxhb+69wBhfh1qx1nOmlJfhIfoqh4buxhOd3vNZp1BCtEd22jW5VjbRqkitd1VF
	 SxCWns+QAknxLD+zyvdxvjefANUQGRKK5WWdZOK/gp2EO1REniofODfd1qD8lVjNO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnmHXukC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1E0D2606A32E;
	Mon, 14 Dec 2026 02:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnmHXukC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 147141F00936;
	Mon, 14 Dec 2026 02:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214684;
	bh=CFOq/d5UW0PYblcDIQxyr+05tTpMWcl5rN/yqprZj6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SnmHXukCbgzogdmbLAzfn4ziZwK0PbocyvutxhRGBMZMaFk/zys+rA2UDEtidh3sL
	 LLHQ2mUlGF0WmWGuJPJx0wxQTHG9yZ3SE49FT+qAeppsaRHOiMzdnSTMuBHcu59PxJ
	 +B7BS+Qd5RyiBd//EblSHBawBbFS0iSJ3MNjFQfhpKisUbI4vC1WlbzK6cv8yI4JIY
	 foEz8QmvHK/jDrcw7j+Wdzo/so4GCTeqEbtWKhsjqFrx75GEmaiMa+m7lwevFeHF7j
	 +H7sKmxwZ2oL0FrcYg2qDurcyhvfOfl/FLUgZBKpj/GKlHklvrYRL2iAsaeBLp4vBg
	 i+2b+7T2Zr95g==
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
Subject: [PATCH v2 24/32] KEYS: trusted: Verify embedded TPMKey policies
Date: Mon, 14 Dec 2026 04:14:11 +0200
Message-ID: <20261214021420.1799762-25-jarkko@kernel.org>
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

A TPMKey can carry a sequence of policy commands alongside the sealed
object. Validate the operands and check the resulting policy digest
against the public area using the object's name algorithm. Keep the
unsupported authPolicy field out of the command decoder.

Follow James Bottomley's PCR and counter/timer encoding and the
TPMKey decoder in tpm2-library. Also accept the length-prefixed PCR
digest emitted by tpm2sh 1.2.7. Track the effective locality separately
from the input byte extended into the policy digest.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.1
Link: https://lore.kernel.org/r/20240524130459.21510-4-James.Bottomley@HansenPartnership.com
Link: https://lore.kernel.org/r/20240524130459.21510-6-James.Bottomley@HansenPartnership.com
Link: https://github.com/jarkkojs/tpm2-library/tree/663d01da970c/crates/tpmkey
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/tpm_command.h               |   6 +
 security/keys/trusted-keys/tpm2key.asn1   |  14 +-
 security/keys/trusted-keys/trusted_tpm2.c | 236 +++++++++++++++++++++-
 3 files changed, 237 insertions(+), 19 deletions(-)

diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 1e62fcd9a340..0a9f3e1ac8d0 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -231,15 +231,21 @@ enum tpm2_command_codes {
 	TPM2_CC_CONTEXT_SAVE		= 0x0162,
 	TPM2_CC_FLUSH_CONTEXT		= 0x0165,
 	TPM2_CC_NV_READ_PUBLIC		= 0x0169,
+	TPM2_CC_POLICY_AUTH_VALUE	= 0x016B,
+	TPM2_CC_POLICY_COMMAND_CODE	= 0x016C,
+	TPM2_CC_POLICY_COUNTER_TIMER	= 0x016D,
+	TPM2_CC_POLICY_LOCALITY		= 0x016F,
 	TPM2_CC_READ_PUBLIC		= 0x0173,
 	TPM2_CC_START_AUTH_SESS		= 0x0176,
 	TPM2_CC_VERIFY_SIGNATURE	= 0x0177,
 	TPM2_CC_GET_CAPABILITY		= 0x017A,
 	TPM2_CC_GET_RANDOM		= 0x017B,
 	TPM2_CC_PCR_READ		= 0x017E,
+	TPM2_CC_POLICY_PCR		= 0x017F,
 	TPM2_CC_PCR_EXTEND		= 0x0182,
 	TPM2_CC_EVENT_SEQUENCE_COMPLETE	= 0x0185,
 	TPM2_CC_HASH_SEQUENCE_START	= 0x0186,
+	TPM2_CC_POLICY_PASSWORD		= 0x018C,
 	TPM2_CC_CREATE_LOADED		= 0x0191,
 	TPM2_CC_LAST			= 0x0193, /* Spec 1.36 */
 };
diff --git a/security/keys/trusted-keys/tpm2key.asn1 b/security/keys/trusted-keys/tpm2key.asn1
index d15dfcf593a5..060915ff466d 100644
--- a/security/keys/trusted-keys/tpm2key.asn1
+++ b/security/keys/trusted-keys/tpm2key.asn1
@@ -15,16 +15,12 @@ TPMKey ::= SEQUENCE {
 	privkey		OCTET STRING ({tpm2_key_priv})
 	}
 
-TPMPolicySequence ::= SEQUENCE OF TPMPolicy ({tpm2_key_policy})
+TPMPolicySequence ::= SEQUENCE OF TPMPolicy
 
 TPMPolicy ::= SEQUENCE {
-	commandCode	[0] EXPLICIT INTEGER,
-	commandPolicy	[1] EXPLICIT OCTET STRING
+	commandCode	[0] EXPLICIT INTEGER ({tpm2_key_policy_code}),
+	commandPolicy	[1] EXPLICIT OCTET STRING ({tpm2_key_policy_params})
 	}
 
-TPMAuthPolicySequence ::= SEQUENCE OF TPMAuthPolicy ({tpm2_key_auth_policy})
-
-TPMAuthPolicy ::= SEQUENCE {
-	name		[0] EXPLICIT UTF8String OPTIONAL,
-	policy		[1] EXPLICIT TPMPolicySequence
-	}
+--- Reject authPolicy without invoking the policy command actions.
+TPMAuthPolicySequence ::= SEQUENCE OF ANY ({tpm2_key_auth_policy})
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index fc0ef9965a0d..bbfb2923764c 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -9,11 +9,13 @@
 #include <linux/string.h>
 #include <linux/err.h>
 #include <linux/tpm.h>
+#include <linux/tcg_hash.h>
 
 #include <keys/trusted-type.h>
 #include <keys/trusted_tpm.h>
 
 #include <linux/unaligned.h>
+#include <crypto/utils.h>
 
 #include "tpm2key.asn1.h"
 
@@ -95,33 +97,219 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 	return work1 - payload->blob;
 }
 
+#define TPM2_MAX_POLICY_COMMANDS	8
+#define TPM2_MAX_POLICY_PCR_BANKS	16
+#define TPM2_MAX_POLICY_PCR_SELECT	4
+
+enum tpm2_policy_auth_mode {
+	TPM2_POLICY_AUTH_NONE,
+	TPM2_POLICY_AUTH_VALUE,
+	TPM2_POLICY_AUTH_PASSWORD,
+};
+
+struct tpm2_policy_cmd {
+	u32 code;
+	u16 len;
+	const u8 *params;
+	const u8 *pcr_digest;
+};
+
+struct tpm2_policy {
+	unsigned int count;
+	enum tpm2_policy_auth_mode auth_mode;
+	u16 hash_alg;
+	u16 digest_size;
+	u8 locality;
+	struct tpm2_policy_cmd cmds[TPM2_MAX_POLICY_COMMANDS];
+};
 struct tpm2_key_context {
 	u32 parent;
 	const u8 *pub;
 	u32 pub_len;
 	const u8 *priv;
 	u32 priv_len;
-	bool has_policy;
+	struct tpm2_policy *policy;
 };
 
+static int tpm2_policy_parse_pcr(struct tpm2_policy_cmd *cmd, u16 digest_size)
+{
+	const u8 *params = cmd->params;
+	size_t offset = sizeof(u32);
+	size_t len = cmd->len;
+	u32 count;
+	u8 size;
+
+	if (len < digest_size + sizeof(u32))
+		return -EINVAL;
+
+	/* tpm2sh 1.2.7 uses TPM wire order instead of policy hash order. */
+	if (get_unaligned_be16(params) == digest_size) {
+		if (len < sizeof(u16) + digest_size + sizeof(u32))
+			return -EINVAL;
+		cmd->pcr_digest = params + sizeof(u16);
+		params = cmd->pcr_digest + digest_size;
+		len -= sizeof(u16) + digest_size;
+	} else {
+		len -= digest_size;
+		cmd->pcr_digest = params + len;
+	}
+
+	count = get_unaligned_be32(params);
+	if (!count || count > TPM2_MAX_POLICY_PCR_BANKS)
+		return -EINVAL;
+
+	while (count--) {
+		if (len - offset < sizeof(u16) + sizeof(u8))
+			return -EINVAL;
+		offset += sizeof(u16);
+		size = params[offset++];
+		if (size > TPM2_MAX_POLICY_PCR_SELECT || size > len - offset)
+			return -EINVAL;
+		offset += size;
+	}
+	if (offset != len)
+		return -EINVAL;
+
+	cmd->params = params;
+	cmd->len = len;
+	return 0;
+}
+
+static int tpm2_policy_step(struct tpm2_policy *policy,
+			    struct tpm2_policy_cmd *cmd, u8 *digest)
+{
+	const u8 *params = cmd->params;
+	__be32 code = cpu_to_be32(cmd->code);
+	u16 alg = policy->hash_alg;
+	u16 size = policy->digest_size;
+	union tcg_hash_ctx hash;
+	u8 args[TPM2_MAX_DIGEST_SIZE];
+	int rc;
+
+	if (cmd->code == TPM2_CC_POLICY_PASSWORD)
+		code = cpu_to_be32(TPM2_CC_POLICY_AUTH_VALUE);
+
+	tcg_hash_init(alg, &hash);
+	tcg_hash_update(alg, &hash, digest, size);
+	tcg_hash_update(alg, &hash, &code, sizeof(code));
+
+	switch (cmd->code) {
+	case TPM2_CC_POLICY_PCR:
+		rc = tpm2_policy_parse_pcr(cmd, size);
+		if (rc)
+			return rc;
+		tcg_hash_update(alg, &hash, cmd->params, cmd->len);
+		tcg_hash_update(alg, &hash, cmd->pcr_digest, size);
+		break;
+	case TPM2_CC_POLICY_COMMAND_CODE:
+		if (cmd->len != sizeof(u32))
+			return -EINVAL;
+		tcg_hash_update(alg, &hash, params, cmd->len);
+		break;
+	case TPM2_CC_POLICY_LOCALITY:
+		if (cmd->len != sizeof(u8) || !*params)
+			return -EINVAL;
+		/* Intersect ordinary masks, but hash the input locality. */
+		if (!policy->locality)
+			policy->locality = *params;
+		else if (policy->locality < 32 && *params < 32)
+			policy->locality &= *params;
+		else if (policy->locality != *params)
+			return -EINVAL;
+		if (!policy->locality)
+			return -EINVAL;
+		tcg_hash_update(alg, &hash, params, cmd->len);
+		break;
+	case TPM2_CC_POLICY_COUNTER_TIMER: {
+		union tcg_hash_ctx operand;
+
+		/* operandB || offset || operation, without the TPM2B size. */
+		if (cmd->len < 2 * sizeof(u16) ||
+		    cmd->len - 2 * sizeof(u16) > TPM2_MAX_DIGEST_SIZE)
+			return -EINVAL;
+		tcg_hash_init(alg, &operand);
+		tcg_hash_update(alg, &operand, params, cmd->len);
+		tcg_hash_final(alg, &operand, args);
+		tcg_hash_update(alg, &hash, args, size);
+		break;
+	}
+	case TPM2_CC_POLICY_AUTH_VALUE:
+		if (cmd->len)
+			return -EINVAL;
+		policy->auth_mode = TPM2_POLICY_AUTH_VALUE;
+		break;
+	case TPM2_CC_POLICY_PASSWORD:
+		if (cmd->len)
+			return -EINVAL;
+		if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC))
+			return -EOPNOTSUPP;
+		policy->auth_mode = TPM2_POLICY_AUTH_PASSWORD;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	tcg_hash_final(alg, &hash, digest);
+	return 0;
+}
+
+static int tpm2_policy_verify(const struct tpm2_key_context *ctx)
+{
+	/* TPM2B size, type, nameAlg, objectAttributes, authPolicy size. */
+	const size_t auth_policy_offset = 4 * sizeof(u16) + sizeof(u32);
+	struct tpm2_policy *policy = ctx->policy;
+	u8 digest[TPM2_MAX_DIGEST_SIZE] = {};
+	unsigned int i;
+	int rc;
+
+	if (ctx->pub_len < auth_policy_offset || ctx->priv_len < sizeof(u16) ||
+	    get_unaligned_be16(ctx->pub) != ctx->pub_len - sizeof(u16) ||
+	    get_unaligned_be16(ctx->priv) != ctx->priv_len - sizeof(u16))
+		return -EINVAL;
+
+	policy->hash_alg = get_unaligned_be16(ctx->pub + 2 * sizeof(u16));
+	policy->digest_size = tcg_hash_digestsize(policy->hash_alg);
+	if (!policy->digest_size)
+		return -EOPNOTSUPP;
+	if (get_unaligned_be16(ctx->pub + auth_policy_offset - sizeof(u16)) !=
+	    policy->digest_size || ctx->pub_len < auth_policy_offset + policy->digest_size)
+		return -EINVAL;
+
+	for (i = 0; i < policy->count; i++) {
+		rc = tpm2_policy_step(policy, &policy->cmds[i], digest);
+		if (rc)
+			return rc;
+	}
+
+	if (crypto_memneq(digest, ctx->pub + auth_policy_offset, policy->digest_size))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int tpm2_key_decode(struct trusted_key_payload *payload,
 			   struct trusted_key_options *options,
 			   u8 **buf, unsigned int *blob_len)
 {
 	struct trusted_key_tpm *private = options->private;
-	int ret;
-	struct tpm2_key_context ctx;
+	struct tpm2_policy policy = {};
+	struct tpm2_key_context ctx = { .policy = &policy };
 	u8 *blob;
-
-	memset(&ctx, 0, sizeof(ctx));
+	int ret;
 
 	ret = asn1_ber_decoder(&tpm2key_decoder, &ctx, payload->blob,
 			       payload->blob_len);
 	if (ret < 0)
 		return ret;
 
-	if (ctx.has_policy)
+	if (policy.count) {
+		if (private->policyhandle)
+			return -EINVAL;
+		ret = tpm2_policy_verify(&ctx);
+		if (ret)
+			return ret;
 		return -EOPNOTSUPP;
+	}
 
 	if (ctx.priv_len + ctx.pub_len > MAX_BLOB_SIZE)
 		return -EINVAL;
@@ -142,13 +330,41 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	return 0;
 }
 
-int tpm2_key_policy(void *context, size_t hdrlen,
-		    unsigned char tag,
-		    const void *value, size_t vlen)
+int tpm2_key_policy_code(void *context, size_t hdrlen, unsigned char tag,
+			 const void *value, size_t vlen)
 {
 	struct tpm2_key_context *ctx = context;
+	struct tpm2_policy *policy = ctx->policy;
+	const u8 *v = value;
+	u32 code = 0;
+	size_t i;
+
+	if (policy->count >= ARRAY_SIZE(policy->cmds))
+		return -E2BIG;
+	if (!vlen || vlen > sizeof(code) || (v[0] & 0x80) ||
+	    (vlen > 1 && !v[0] && !(v[1] & 0x80)))
+		return -EINVAL;
 
-	ctx->has_policy = true;
+	for (i = 0; i < vlen; i++)
+		code = (code << 8) | v[i];
+
+	policy->cmds[policy->count].code = code;
+	return 0;
+}
+
+int tpm2_key_policy_params(void *context, size_t hdrlen, unsigned char tag,
+			   const void *value, size_t vlen)
+{
+	struct tpm2_key_context *ctx = context;
+	struct tpm2_policy *policy = ctx->policy;
+	struct tpm2_policy_cmd *cmd = &policy->cmds[policy->count];
+
+	/* The preceding commandCode action caps the number of entries. */
+	if (vlen > MAX_BLOB_SIZE)
+		return -E2BIG;
+	cmd->params = value;
+	cmd->len = vlen;
+	policy->count++;
 	return 0;
 }
 
-- 
2.47.3

