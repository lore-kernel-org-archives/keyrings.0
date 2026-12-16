Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422674;
	b=RmrOy9fZTtJTIX7tIj+zapXqHZfMOYzvtOy+xn0wP9qUJgvVDb8JSRbqCieREzRe92sB
	 G71cEe45B8kjf74JSe4x84e8Tfv4esaaqNEmiT5BnBQGbMQHb9SQoNyhbci6eBz8yLda6
	 1C5Ux4Q4rZOYDL0i3JD2i/x0vam2V0hZ4Ug0+mQsnQkfagcVnlS//J0nlJwE3IrJjEhHT
	 54Dlo8hBBfTa75bJlZJhRj1MqyBgGVYav121jqGwwj99WLZn9nS1MAudKxUcuL0rKAAXm
	 WmKJqr7SegWvXOhIul23sw3iqdRVE43NvvG/m0wY3C7jXF3DY8PK17W57A0bkUy4RfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422674;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	b=NDo//Nyd3lvT2uIbxlDsYT3pzRZsUYQyBCf7TSsA905r8TEBsO7D7qPdA7RACJRxbWbt
	 RqaonNC/bb1Cr1evHP6NKV30LHGp4Du6dUUgMj6ZQ/oV5QxiJ68sbB20KwlkkzuqO8js+
	 0t7aDFIpEteo3ypaXLOelkfL3jIVh2BsO9xQfTC53i5OrfC6SedGYTdBjv81fcPBfr3l1
	 I+Wyz/WfP4sZW+MmXBQRP5pnSjLjoIQUT1ugaXyI3Gldp+jG2zTT/M2k3wBlQe66jYLiN
	 SPX9N5zC0ghCLGqOuBunkORPVby0CDv9TmGkh10JQmNC9hI5ibHKIZRhb0c1ub+MSQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIPnHw+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A96606A336;
	Wed, 16 Dec 2026 12:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIPnHw+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85CF1F00936;
	Wed, 16 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422673;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XIPnHw+prW3R9wByW7pvJPJgxtOGCVmnoQ9frcG44E1dOppXe+z8oSWyoLMaBP7G1
	 NDz4D+0HS4JNpERMOnqyexlL7oOLAvZ2XUQWv9wk5aVh4SkqKHjGBtuJsdCdpIWV08
	 jk+PZRFgCHMxx8eQ5rSb0RMjl499vNOLU9lU2VLWjr0SRG4u+KUX+goqUycl1M9xI2
	 0MEaY/4e3cowdcM/yJWntLU+NQfbf14JmjnvnuSgBrb3lYzhHKsib1o8RQU8R4udZ2
	 qsjsuWZ+NLU34b6CPYb+iaZt6/biBLy/ycInopfTjAKglmPx5Zly+YFc2f1rp90ULg
	 eA+CEAGS49+Zg==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:04 +0100
Subject: [PATCH v9 04/11] Documentation/security/keys: fixup function name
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
Message-Id: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=880;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=yIHvpiweIAuxxVqephqS1I279bBXE9X6X4rNhWIZIWw=;
 b=FFtJyd+X7bUya0RW2Gyp2/84ikOkQInfteoQO4uKUF+La5pJbFDvH5blnvHa3bX9Z/5ObNHHt
 rQSIjAsHoRBBcW840yRxpsFoEvmavBhq79Q1gK7Baa+6IjXX+r2biJW
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

The function is called 'key_validate()', not 'validate_key()'.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/security/keys/core.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
index 37ed42382f1672a5c822e7a042b077ffb84c7abd..c0f69e93e0c5f0efe0ae2e7a45a3a40391346423 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -1306,7 +1306,7 @@ payload contents" for more information.
 
  *  To check the validity of a key, this function can be called::
 
-	int validate_key(struct key *key);
+	int key_validate(struct key *key);
 
     This checks that the key in question hasn't expired or and hasn't been
     revoked. Should the key be invalid, error EKEYEXPIRED or EKEYREVOKED will

-- 
2.51.0

