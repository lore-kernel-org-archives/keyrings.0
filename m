Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438914;
	b=FYEQkY30ZWDr5iUpuk4k30Ri9eMxoOftH2bdOWY0zMoxjG0ePBlEu5I2tTbAGieBp30U
	 PiK+mWWzhElMosHFTLOTWi0IzIcQwb2a8CFhA3wVIL2uIgMBh19DLylHs7/4FgaG8bz1Y
	 Y6QmhayHGPaaVUBsU27rPZidftkiJOwAzhOrf63hjY8DSV+UHOD8GTWVUKYSK4mbjD9vS
	 oyyt+xsFaXwfUt9awBF1q+Y5KW5MJzGJmiG87EauzQ8FuuseGHIueIAyaiMZxBUTMPACO
	 wSmvLfWegEkM8fGHgJ2TtvLshmIzlfWzEmF0iJiG2IOA1ybVi1fyB/KU2dViwyrBtlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438914;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=;
	b=In4Qnbu/62j629A6fCFGywDa9/n6sA7UnNsFHwwzsbBiK2AKBd4cPmtlX0Whgd5jblS1
	 8R7iiq9oiaVmf/Qc2E5/Vg0s158hovTZYyfnayBhGnOV+Iq2WbOo/E0VWe9FzONLhel3t
	 a/25gr/S0x1rX0TcAXYeXXN8FuRUCyU6KQkMr+5A0ChWAptGj/G6CnqmkWMo0tqsCk8DN
	 LeoCcDX+a4ev16LYTOJ+dEo6JNP91olfgFiNKRzKvYiA3j3EdxSUZEKs7jGTNkiEJDUGb
	 obFVSCMbmckj+WiynGFbSxvKFfgSQadER6o5+yDi31MPkVlRIyOESMO1yf0WUxq1hng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGrc7MnQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC17C606A320;
	Wed, 16 Dec 2026 16:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGrc7MnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B381F01567;
	Wed, 16 Dec 2026 16:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438914;
	bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KGrc7MnQzANURI5EamBcTwH+GkQXddVTWBTujNWD3Bf68zelByGkdcfHCiiFA16Dl
	 sNoJJDZ3jkjClvmrNOBbdh5KSr3LjNauG493c5D1KkwWAlZIbSGLfCKkhOC4mEOAwS
	 dJB9pQvjl1ItRG0VuXgCzbNiT8IaJyW9JqIDIppCQC4f97VU+TBJAI7Z1bub+pa3RV
	 ESANbibHAkrSCoxMnR5Cm6YodJpHEFuOQz6tTRksawxGcDY0yd/e76PipPxowCqiHW
	 u2fKKTnN48Ael5Lfzzr/o/VB+lz6RUWbBpY17EeNUy6TkfjLNSSItoZBWIG27489fk
	 kr0QAHSF2V8qw==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:34:57 +0100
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
Message-Id: <20261216-dhchap-keyring-v4-v10-2-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=1378;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=T32buuyk1ZKerXW1QRGbo9rl1l9/fX15rgMa6YWCKrA=;
 b=ja8TK7SOV6xIW0AMY9qOks0r4hLxNYQC7qCKIXu9yLCcgMY74Vdiuv0MmPcoQfC37NP0w1xYu
 YuUj0Pu5543Bn0DajyN+OGn+xbBHh5AHur4iGcrO60KsPVFrw2JsX5i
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

