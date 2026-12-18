Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598731;
	b=B/5QzaCyCV6yG2KSViJ9K+TQwuYkXG8tjtGQ8a5qWFrEqvY4L9md+jGdtSBsn7pPE5Gu
	 4rwlHWgSyn2B0k8Tv4IFzjoUW9q/EO27OngkJD8sjY+AmWIR8Y7Bp0LHcLfpClVRscToH
	 A1M5XzYy6lgQY1P4Hb7PHvjchBlvEQmY8qXRKJDUr1VzbHhWjiaNroS35eybtbxyfJfoX
	 8vm4RpQN3FEl09hOQVPXGPmV+ueJd6rPOwYLCGsk9MsxAHLfkDQK/zAUChDjXMYknCxWB
	 3hF2Ueiw7qoP/WPTYLfYhSLRhu8bXfnf/NOvacpCUpXxPBu7Fe5eQuNJ0H/IxtfXhaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598731;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mulbGgAawAp7zUngm6AJYvVW1PHZF62Dn898bW7puh4=;
	b=N49fQUvjpe6inyVn/5u3YzewgB7OAD/I21jGtaKwBd8wDKC/5LF/t4/zPU4bOnV1FkVG
	 pibEPoZ1Gq4c7Q1lOKnH9wvtWy0DK7exJoz2QIRhx4UTzxf8P8ODoZF5i2D7OXRaaTftW
	 nRmDOBIl7X3bgICfDQjv5vunegXXtXeRNbfRKlw/XERGdyRMbYgY+pttNYwAnzOoS6sF4
	 zcHBTpmJFNCGmReFqez2eL5UARXvp2RIqdV1OFaAiMebWHKTe/94SMYLNqinC2QjsvDGG
	 +rW4TQHBbBf5x0YWSMs2P6aQCOMtQ3b34fWyhocQOgsmbWNNb0jppTFXvCZGdrj6C7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccAL6oyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C1460A2609;
	Fri, 18 Dec 2026 12:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccAL6oyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8675A1F000D9;
	Fri, 18 Dec 2026 12:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598731;
	bh=mulbGgAawAp7zUngm6AJYvVW1PHZF62Dn898bW7puh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ccAL6oypX/vZqreB1JrcdRRj1/v41efVJIeaPf1UoXSkQV0OONBzQ6vTO/Twtnivw
	 PyD2AOB0IJrZlj1RI32COGF9eGMNohfKva7fHOCH6WBLkZFfXYoHPEqAcwUUwaV29D
	 Buoz17lJ8Dq7KJIOxpKhzf9LZPBvUeWyJMSfKuAIEB+OuG/oh9V7LN6jMtPvwKgaGN
	 0ixe18306DpYDDzYSUX+WAS5uXFDuxaqWd6afJWgrQUL9V6pXkx0Y4T9fCi5hwUCIx
	 6riHgb86s6HYRRiHntywsv7X7a0YnCvRGdUXyb/DzcgW+KVItgmkHv59b1N3tfw+yP
	 q3qFEnJliWxgQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 13:58:31 +0100
Subject: [PATCH v11 02/11] nvme-keyring: use user_describe()
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-dhchap-keyring-v4-v11-2-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>, 
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598717; l=1435;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=aaj+6hrKjPJ58Hze1b8kyuaL1n07utpXq5uW0XNGNfs=;
 b=GZeMP0EYfTuLjRSi8wZtrykpMiW9eAOnYeIxFJWOx/PkGMHq8wpTCnlMlZSCQET7zgw/qMsQG
 HLZsMqehG9dA/HVqtQEg7IefTWRIIYAJGltzRX16ZzlalnoMy2t4qas
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

The .describe callbacks are indentical to user_describe(), so use
the generic function.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -4,7 +4,6 @@
  */
 
 #include <linux/module.h>
-#include <linux/seq_file.h>
 #include <linux/key-type.h>
 #include <keys/user-type.h>
 #include <linux/nvme.h>
@@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
 }
 EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
 
-static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
-{
-	seq_puts(m, key->description);
-	seq_printf(m, ": %u", key->datalen);
-}
-
 static bool nvme_tls_psk_match(const struct key *key,
 			       const struct key_match_data *match_data)
 {
@@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
 	.instantiate    = generic_key_instantiate,
 	.revoke         = user_revoke,
 	.destroy        = user_destroy,
-	.describe       = nvme_tls_psk_describe,
+	.describe       = user_describe,
 	.read           = user_read,
 };
 

-- 
2.51.0

