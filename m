Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422665;
	b=CxY2QLWsdH842yq8/xZFsOeJ7gYaEStNF6Z61zJVXH5wNbyH3facUgIH5bIAoffNVo0z
	 tB5zV+R70lEvNlQbRUvpXU5XS592tvJ1tK6NAU513ue/e74jLBfWdNl/vNlShI8MrWZkV
	 3mlLsL+FCb+6Ugwr/7m8kf54NhrTJ99N9dJ8ceQqBZoYrN4rtPl5PcZZs3A7Z00gX1kN+
	 pk536Ju3eXeJN/RlBHWBv1m+jM5OFNcrVSyPOrkm57lDLWv3/TbhStjXr3sWVpkigLgF0
	 WPc9WE8zFEBB1wueLiv+V89fCdBYo9IlMG+C6sw1nxpSoIUQYsYuQBDtcL+Z2wm2P5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422665;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=;
	b=pIQtuHMaESPU7sJb/jePuppvQ7s6dK/EKkbtg5vZV6+QsunDO2lmrWPgDixqQXq0ISoE
	 V7wSdrt+/uZEmTHFUEW3ZCiPl5bkkpcUFww8fN8WVUPUoZYdez1d0vTyrDT0D3OTs3v05
	 1R6+2mENeF7QrNdz65WRRCMER9KDbTaXk7lg8OXHt+Yf7e3Xg/kJujjjWJ5SE25MDMXwA
	 fAikq4teqwz+bZtbGR1SJ1FjWg59XO58OUr6UBL/zHOtSsJRebr/iebTJwHDAVOzZ5eaw
	 BnxjHQH47BSaD8/jTiiaRtJ9HIRhL0eYJEgEbhFrDE+C96YXLIYhxv9+OuPO5j1VRdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShvV7gVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F58606A327;
	Wed, 16 Dec 2026 12:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShvV7gVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1E81F01566;
	Wed, 16 Dec 2026 12:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422665;
	bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ShvV7gVl9Ijfu38xsK6nsZjCKYxAF/uCSn3V5Tt7sKU0iilTjfbqsGAkp8udjqlMs
	 WFdArDZD784NYlE0aNoN7MkZYs1H/2weWpYXDSaHjorj2dbCXW0z+XFrGkMxACPwAa
	 xRg8lCg3mQ8Bm5U8Fl9IfOkBlThO4SDwxxGOT09nc6bZISjIeQSXXgANXM2VJXqDeN
	 b7fN7C46aQiYFhRrZ5M6LlJ8Q3fYeSf8efLtR/V5NRi5s+78G0CnC2QPG6naeqMz6p
	 ynZcSPSCvSLEvMS4Ot/69X+myoOnS/6kBpUsP+cZTkriRtsEvaGjqcPQ0iTcQ1VtNx
	 REkqWl6Y6vSng==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:02 +0100
Subject: [PATCH v9 02/11] nvme-keyring: use user_describe()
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
Message-Id: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=1207;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=kAKIcbQAcNi6lms7j0mLUTg5SVbk+fSdLiDpRBTBzL8=;
 b=SMkSHY4efZClYi2evLzc9+d+pDxXC3UJqbqKVZ+vdsDWdsgDIcDZBNz7ou2r3tDLMWFytPCWu
 UILJrMKkHS6BX2AMiuWe8dKy1oviQrM07ppp22wVlOI8PQxDXcu4seG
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

