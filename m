Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586276;
	b=Nyf/lOB86YjTVwtZLgrQnuMVo+XG1sYt/RAzwTwWByscq91OpcF2m77FJYismcIPmR2+
	 n4XxLr2bBMU84GWjWyObSJB6yAgEAxUXbPIrH7A7pDsydtvDeQt6VztzwAxg0A/00sVTp
	 McX6k+aZHwad6UumK342JnIjsExdlyDPcFhB2iBg36qTlKt7mcaIXoXUgwWF/6vgWS3d6
	 MCa8h9igIiQcPdon+zV2wAbn2yACV7k0ZoQ6TxZGeAhbqpB6aQzBkyUqt/lUFTYEOANuu
	 cn7qDPd7fd67xdLr2zbkicj088KkjPaPh3SawTlnbmQhFzCPGrsJWUMHCFfxGF5uaXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586276;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=;
	b=TvAe2mAy5dzMzQqrqajO2QoOXPO1ChsNr6mEKiEpzFMrCUQICy8dfWNz4+zwQuPhO2i9
	 QDPFtv+rLglAN6lQcEB6qlPwb8QxwO+pGmS3D9HzEDzQVqZXUUSszIxMcMo2z3Ke4lKo0
	 OpRgq+rQbHFpkbrY57FQV9Z7hK+Og/i2QfGgKryir3rS8HQUeRviHFzynQkbT76d8f5yX
	 /NUUo1sQPFeEbck9Z3Nx9VGclzOERCnP6xuE9Q5XcFQKFk8DPytTwGStpcTbXeN5YhSe1
	 qpfZiHQDD03tSn1NFLAMgjvz9pcGtkDiRPAN1Q7Z9ARUXOHmQzILYldTRFMjgeeHa8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmDGN56e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12F0606A32F;
	Fri, 18 Dec 2026 09:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmDGN56e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B1B1F000E4;
	Fri, 18 Dec 2026 09:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586276;
	bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PmDGN56ea6Y4KP9hDtCgLoyalNCb/Pr1nmOE9fxDd6B/X8BgxPAdYZ58136vADzSh
	 vQqhSpcXJentsnYlAkwSt3glaojrhWW7yvZbGPEOBuF7TkGH+LWkji/vJL2y2pGLb0
	 643LhvmAngEWgxOSBCjChXkdQon8tYg9nYlhoF6iFMB4vDMxnG+lG4WKgp0F/rWcKN
	 eTt8WUrTqE0CmM/VH66Xvh0WnCNSwerfwc99FR8poogFl6fnQkjJwj61vT4Hp9Pj7K
	 vbjtmWYp1dsRiUVqF/R/3wdl2q6rsoEdLsEr3jCxWN3jCfrSYI0f9aB92a5tbqv148
	 S+31oXgUv1r8g==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 10:30:37 +0100
Subject: [PATCH v10 02/11] nvme-keyring: use user_describe()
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
Message-Id: <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586261; l=1378;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=T32buuyk1ZKerXW1QRGbo9rl1l9/fX15rgMa6YWCKrA=;
 b=c7C+QXuZFxsRv1NBln9XEt3Y2jL5AYdTT9a5CXWsGss3Nu7+JrM3xk2y7nCaUUWb0xXcQfixW
 dSYaLkhNrMlBjc+/1TGAY2wjY/sTPvd4MAQ/EiQ/HD/79D+JCyddZVN
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

The .describe callbacks are indentical to user_describe(), so use
the generic function.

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

