Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661416;
	b=lo22vN8hJMF31/wbfUC6LY/9ivE7J+ft5XHoYMCJ9R8NURAG5ezWyF7xQUTTyNecYgZZ
	 n4+iZ35Hskp8StpiXVAXTD48EUneSpXPw3fRKbqsxLDknQYNjyxdqLZgcKH1Go5uURX8C
	 K/wWx23OLf4hh/JSONl//HDuzrOnQda+687UbTz59knULAA68BFoM1tXEnGKpP7RhWpZs
	 nNtSl542W/TyGmQ/nGPj4o7hH698mgs7BKj+Et7ZE1BRXq5PuOL3LiuQ38B7vhbghcIYL
	 GbrznyqtL9z1OM1HysMzkojMWrnUUbqevUfN5iTNvuoswlWpPu4jB2gy0I3dIJ4hBhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gQGU9wbIoh5iJH7noQprrsWmFqYynuwh+wo7z4CUPFE=;
	b=bysiDTh2H4kgE60HKOKAb+R4mrjOHrKG8FTlmiQvbc54HwR4hdgXq9U1eGkLyEwb9026
	 mSgvr7X1FIpzUSKKK+CejWS0sGSec6KRqxw8KhC4R/pwHCZewyxVUbFXZi9vui+JZkW7G
	 COfPGkbjnyIcdBfVcFEOZZ6FLmn6GgwDXQYjMLiwECKP+bDBazfm853vqjjwYnl8G2P3D
	 tRKxFU1ZmTsskxu1Vv/l7TkrrnBlDuVWsZ3J6BDpKVFnqso/9kwX6OKa/Tt+I5RZqGiTu
	 ZrAqBRLbDE3XDy4bNBtFEMlihQmtXQQuIn5ddhT462Vj27HrorSaPdCQgI4tRgm+qGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J00hc97z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7D26E606A31F;
	Mon,  7 Dec 2026 16:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J00hc97z
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C334D1F00A11;
	Mon,  7 Dec 2026 16:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661416;
	bh=gQGU9wbIoh5iJH7noQprrsWmFqYynuwh+wo7z4CUPFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J00hc97zwKVrq5KQLxwBFnzYN0U+XWRvWBWp+g5lCe3UjyRJ5E7DDaGa7cvq2rm/D
	 IZudNpxU4aqgwsnrrWil/BaLwQ0kiWHSPvaufPxoxMqLDKQveZlR2ZZU00edv6w1Xm
	 +rYNBqDLVVohHb3lnL7iFcDqlg9dQ8DiOspD7JuoschzmSk71HwZR97ZxO9VgF9liw
	 0++pJa6sWQTSe6ro5D2ie4mV05KYGIQjRZkveBxIirSHCJtkF6Zc7I2gK/jq2A64RC
	 kczuDcfbuZeWtExI9G0wKgPAkyxmIrNzEOJbQbddBfJGxGRohqhxYvXw5nLusTZZzT
	 VztsNoet/XzhA==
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
Subject: [PATCH 12/14] KEYS: trusted: Verify embedded TPMKey policies
Date: Mon,  7 Dec 2026 18:35:52 +0200
Message-ID: <20261207163555.1045690-13-jarkko@kernel.org>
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

TPMKey can carry a sequence of TPM commands alongside the sealed object.

Parse at most eight supported commands, validate their operands and
check the computed SHA-256 policy digest against the public area before
allowing the sequence to be replayed.

Derived from github.com/jarkkojs/tpm2-library Rust crates.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/tpm_command.h               |   6 +
 security/keys/trusted-keys/tpm2key.asn1   |   6 +-
 security/keys/trusted-keys/trusted_tpm2.c | 199 ++++++++++++++++++++--
 3 files changed, 198 insertions(+), 13 deletions(-)

diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 893093d1c9ac..4a918ec8c80d 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -229,15 +229,21 @@ enum tpm2_command_codes {
 	TPM2_CC_CONTEXT_LOAD		= 0x0161,
 	TPM2_CC_CONTEXT_SAVE		= 0x0162,
 	TPM2_CC_FLUSH_CONTEXT		= 0x0165,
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
index d15dfcf593a5..16d7f1f871ef 100644
--- a/security/keys/trusted-keys/tpm2key.asn1
+++ b/security/keys/trusted-keys/tpm2key.asn1
@@ -15,11 +15,11 @@ TPMKey ::= SEQUENCE {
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
 
 TPMAuthPolicySequence ::= SEQUENCE OF TPMAuthPolicy ({tpm2_key_auth_policy})
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index a8bcb40bd50e..fae89855e7a3 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -14,6 +14,8 @@
 #include <keys/trusted_tpm.h>
 
 #include <linux/unaligned.h>
+#include <crypto/sha2.h>
+#include <crypto/utils.h>
 
 #include "tpm2key.asn1.h"
 
@@ -95,33 +97,182 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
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
+};
+
+struct tpm2_policy {
+	unsigned int count;
+	enum tpm2_policy_auth_mode auth_mode;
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
 
+static int tpm2_policy_hash_pcr(struct sha256_ctx *hash, const u8 *params,
+				size_t len)
+{
+	const size_t sel_offset = sizeof(u16) + SHA256_DIGEST_SIZE;
+	size_t offset = sel_offset + sizeof(u32);
+	u32 count;
+	u8 size;
+
+	if (len < offset || get_unaligned_be16(params) != SHA256_DIGEST_SIZE)
+		return -EINVAL;
+
+	count = get_unaligned_be32(params + sel_offset);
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
+	/* PolicyPCR hashes the selection before the digest, unlike the wire. */
+	sha256_update(hash, params + sel_offset, len - sel_offset);
+	sha256_update(hash, params + sizeof(u16), SHA256_DIGEST_SIZE);
+	return 0;
+}
+
+static int tpm2_policy_step(struct tpm2_policy *policy,
+			    const struct tpm2_policy_cmd *cmd, u8 *digest)
+{
+	const u8 *params = cmd->params;
+	__be32 code = cpu_to_be32(cmd->code);
+	struct sha256_ctx hash;
+	u8 args[SHA256_DIGEST_SIZE];
+	int rc;
+
+	if (cmd->code == TPM2_CC_POLICY_PASSWORD)
+		code = cpu_to_be32(TPM2_CC_POLICY_AUTH_VALUE);
+
+	sha256_init(&hash);
+	sha256_update(&hash, digest, SHA256_DIGEST_SIZE);
+	sha256_update(&hash, (u8 *)&code, sizeof(code));
+
+	switch (cmd->code) {
+	case TPM2_CC_POLICY_PCR:
+		rc = tpm2_policy_hash_pcr(&hash, params, cmd->len);
+		if (rc)
+			return rc;
+		break;
+	case TPM2_CC_POLICY_COMMAND_CODE:
+		if (cmd->len != sizeof(u32))
+			return -EINVAL;
+		sha256_update(&hash, params, cmd->len);
+		break;
+	case TPM2_CC_POLICY_LOCALITY:
+		if (cmd->len != sizeof(u8) || !*params)
+			return -EINVAL;
+		sha256_update(&hash, params, cmd->len);
+		break;
+	case TPM2_CC_POLICY_COUNTER_TIMER:
+		if (cmd->len < 3 * sizeof(u16) ||
+		    get_unaligned_be16(params) != cmd->len - 3 * sizeof(u16))
+			return -EINVAL;
+		sha256(params + sizeof(u16), cmd->len - sizeof(u16), args);
+		sha256_update(&hash, args, sizeof(args));
+		break;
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
+	sha256_final(&hash, digest);
+	return 0;
+}
+
+static int tpm2_policy_verify(const struct tpm2_key_context *ctx)
+{
+	/* TPM2B size, type, nameAlg, objectAttributes, authPolicy size. */
+	const size_t auth_policy_offset = 4 * sizeof(u16) + sizeof(u32);
+	struct tpm2_policy *policy = ctx->policy;
+	u8 digest[SHA256_DIGEST_SIZE] = {};
+	unsigned int i;
+	int rc;
+
+	if (ctx->pub_len < auth_policy_offset || ctx->priv_len < sizeof(u16) ||
+	    get_unaligned_be16(ctx->pub) != ctx->pub_len - sizeof(u16) ||
+	    get_unaligned_be16(ctx->priv) != ctx->priv_len - sizeof(u16))
+		return -EINVAL;
+	if (get_unaligned_be16(ctx->pub + 2 * sizeof(u16)) != TPM_ALG_SHA256)
+		return -EOPNOTSUPP;
+	if (get_unaligned_be16(ctx->pub + auth_policy_offset - sizeof(u16)) !=
+	    sizeof(digest) || ctx->pub_len < auth_policy_offset + sizeof(digest))
+		return -EINVAL;
+
+	for (i = 0; i < policy->count; i++) {
+		rc = tpm2_policy_step(policy, &policy->cmds[i], digest);
+		if (rc)
+			return rc;
+	}
+
+	if (crypto_memneq(digest, ctx->pub + auth_policy_offset, sizeof(digest)))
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
@@ -142,13 +293,41 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	return 0;
 }
 
-int tpm2_key_policy(void *context, size_t hdrlen,
-		    unsigned char tag,
-		    const void *value, size_t vlen)
+int tpm2_key_policy_code(void *context, size_t hdrlen, unsigned char tag,
+			 const void *value, size_t vlen)
+{
+	struct tpm2_key_context *ctx = context;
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
+
+	for (i = 0; i < vlen; i++)
+		code = (code << 8) | v[i];
+
+	policy->cmds[policy->count].code = code;
+	return 0;
+}
+
+int tpm2_key_policy_params(void *context, size_t hdrlen, unsigned char tag,
+			   const void *value, size_t vlen)
 {
 	struct tpm2_key_context *ctx = context;
+	struct tpm2_policy *policy = ctx->policy;
+	struct tpm2_policy_cmd *cmd = &policy->cmds[policy->count];
 
-	ctx->has_policy = true;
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

