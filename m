Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609132;
	b=YXBZYk/0BpX33zygDaF9YhZZBYQ7rszQEZAXV/jAFDTD7L+syJNFUUClKElrDyDHLZAw
	 MVy3yIBH3hAyIBQRLhnJ8MLZrRCAwWalOob024LkoFNoBfG+9/G7fGI+MoMthFa+dEr57
	 +IHdZWxV7tIit44SAnt0p7aXIsEQ8X2RjV2A2DrZpHI338eVLN1HAqq7TABC4s1BmkGsm
	 X9c2kkITsL1BLhItkT3S9V7phJ2pLfhyYBflyebye+7Lzf4gVugGmudW9CvzH5XueMBM2
	 niZJGSMTJTI/vPpbO0oE16J96Jy2gXTFVfV0L4TBJSiElx52LfiePH4kBNQDHNaNQAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609132;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mulbGgAawAp7zUngm6AJYvVW1PHZF62Dn898bW7puh4=;
	b=trCq20DG6T8nReDQ4lu0n25Q/1HXlo9HeizCfs0V4xSrSVd7LYbEb+fnqPtjX0WH/eNU
	 WL96myM6am8EUHneBwgwyCjBHkfprD/411Hui2eMgZh310rJ5dEmVhcRby+szG8XCN7lT
	 oteBdf9lOA87UHRvZr0zxwYqaqN+A8eyq3YhYjimW+v2iCmL74uWeJ354iwTlBc+r7tZx
	 fhG5GeelDsPCbL38WtsPnXq78REk3nCyeOQnT85I9cLFfYlIcvHxaM2/xSzx1U3bqvIPA
	 y4jiQbMtmy0Y/uon5jPFIZat57CALW4c7cFmOtdfsxarM38mgJvAxb2I2KvohM+gFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dog0m1eX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AE7606A32E;
	Fri, 18 Dec 2026 15:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dog0m1eX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C5C1F000DB;
	Fri, 18 Dec 2026 15:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609132;
	bh=mulbGgAawAp7zUngm6AJYvVW1PHZF62Dn898bW7puh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dog0m1eXzmZGB2i608KnqD9vJM3a4g7qnpSIAh/8rs1x2lM+MZrB2UbRWJfjs72Oe
	 s1YZIewxkAQLyFdRi01SYCCARmieoyRf7aDz4u08IVX1yAm0x218bpLAFz+t6vDmud
	 kH58xYS0t2KhM7/37gvSlzKTjlDy+65gVwrPyGGxEZKVYAYMeXLr/GU2s4ScB4i4/B
	 fLF2ujHAsZXnf8bBTupnX2qEQD3CEcsr4G84UeXiQ4s1bwwF/ZGMRFE2HpV/WTpw1J
	 ZE3mbV3KfhfBxSldjxCm5lf8BEwmo1QyaMSXjxDS5dXyT5wSPp9ztbI1ysrJDhw+cP
	 QRWGIahurVEMQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 16:51:54 +0100
Subject: [PATCH v12 02/11] nvme-keyring: use user_describe()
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
Message-Id: <20261218-dhchap-keyring-v4-v12-2-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609118; l=1435;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=aaj+6hrKjPJ58Hze1b8kyuaL1n07utpXq5uW0XNGNfs=;
 b=zKWV0YqYNL8kFOE2xUosdwxZgeKY2qLHACLAJ4zDEmw9YTk7a7I1lR92oi0bTX4MUKDhfuFCL
 C2cAyrCE/imDrMDGjoV9/xLy5SN9sUeqxbREJQ4ijogNIuFzm6/FwoY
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

