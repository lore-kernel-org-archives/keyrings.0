Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732491;
	b=PJ+NUumMfiiSHaCjbRCKM4TbO92U4CTfV0iI+bodnABqtnYwN6ZsJwkhUP7ZpmDdcchw
	 tByLW12TbDADZkMptby6Ans3oWfUhAq88DxBGoRp8ODh2fGMsVuSOV58uVRajH+zqy8P2
	 sUdavMvk04afCacBT1RRFlgXWJzlFvMWJFkIVOCusbZIeXTUp4iycOqxueBiJqIjV+eJo
	 VDdNlChfTRqXD6gNtiTNqQGxvHhuEV5AvXwwjzHBErd2QFZA9KHH5KuZ2eDvPlnm7w+Vo
	 Tlu/clxnT8oG8nUDyWGzgP0jUi+R3FhhaabHipIkeKOyodiaa9zVLTdp04b6kiWsEOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732491;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=;
	b=N2ugz/3HqAWEshQ1TMUUjsud9hTCu/6r+spRF+Nzs5f6lMFmUfjHkjS2TPsWXQBaNxbJ
	 E/x3Jq4+msO95UC5OlffDWT8uVhUdqWGX49irLtEDof3xGNJwh+o5rSRLU69YurCLqr/o
	 Xmm0XhwiE++afdLhlCB1meSJg6wTqHjc+ZmGa3k08S2lcflOuVXbDUPW7XAUNs61/lvKU
	 g0rEGSjrIvcHx/gjeiPAZJP2ul/mc9DWVj7PwyDuhr2nLb+gc85wVI3MevElbnNQ7VFYG
	 0veuVs21giQZjsnu6Tbph4H+fSym2k4tiWQvjK5QeW8Kpvu6HVhzJk2L4Tedyn7qvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgul2fjC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E73606A31D;
	Tue,  8 Dec 2026 12:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgul2fjC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6741F0092B;
	Tue,  8 Dec 2026 12:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732491;
	bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hgul2fjC0KFqWKwDl8wKOmT2bjdWJOLfCNLINQpWzCYO/vC3/PL1lzI45YwS5AuNW
	 9QOfDd9fxidb7lP+b3Nfkzm/XWP1D7kjbMkHjsM7/6bWaRslyYjZC8wHKdwgCdG3fM
	 whXcpGGD5Ct6Bgd0t10GYPZOi+pVYawuprB+kYKc943YyBg/OUw1LedJcWSuWlAXEA
	 eMbWPU9x46hYcJENifsxYd8QzOrFWm20d2QzEp1qkE83V57zJIeKNt/qDTW7gy1Dv2
	 t+J9mCtYOd2JxDqNcXEqz3hf25qXzZ0xtoLt9fi2bOzqGi6Jg4LPMjzZAfOzJ5wlWH
	 Yxi6eqGObzDng==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:04 +0100
Subject: [PATCH v8 02/15] nvme-keyring: use user_describe()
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
Message-Id: <20261208-dhchap-keyring-v4-v8-2-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=1207;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=kAKIcbQAcNi6lms7j0mLUTg5SVbk+fSdLiDpRBTBzL8=;
 b=+APEqmzxFY4d3/J6u79Qu5o3u6vDf6gkLnrYaXCEtWrMsUeXazF2sQrEzXjPtwulF6a5dVkKs
 aPfy54ok/poDx2aVDhjbGKV+qeExUzL/Za2aO5/forrWlk4lfYjFqiB
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

The .describe callbacks are indentical to user_describe(), so use
the generic function.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 87cb51e1f5a7f330af4705f4058f661d15f5984a..f3b6fb60b312be8160135d497ada0c31bae2ef0d 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -42,12 +42,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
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
@@ -85,7 +79,7 @@ static struct key_type nvme_tls_psk_key_type = {
 	.instantiate    = generic_key_instantiate,
 	.revoke         = user_revoke,
 	.destroy        = user_destroy,
-	.describe       = nvme_tls_psk_describe,
+	.describe       = user_describe,
 	.read           = user_read,
 };
 

-- 
2.51.0

