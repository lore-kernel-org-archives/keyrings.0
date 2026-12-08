Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732500;
	b=qCFq7LEN+8nFvKAeusIPdlkSiZwzuW+LLyU1qlKw/b7qoPbbRb7w+ll94396YjFNyBy8
	 aP2o0P5qzlFQkMe+hYhNSccIIHffUMCsHrI66dDTPpv/CBOtSQeLolQQY6RZtWgUvHIKE
	 TLqJI5q7PKmeNbxKkOsD+jwaHFQlnBE38pMvXcPmCMBkYBBqlKffXPeGOvh7UrZlhAZhs
	 kCU/7PZyh7qvNkG6V09/bPksaS8oiPfcUwiHo/Fk930fTZnWeoDeNn+rkOKwPhohdFbf2
	 swLcF87zr/OyG/vmsokaZbNNaDL9SAomKPVLjZErlRKr9/w6MHHWvfZ6GHGz/zzF+dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732500;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	b=XKhPsB8EvC+sg8o4H9VVv+NLSm0811AqNFGGkA8mS8kMBzoUUlzjLu43obkV0OaTFo9w
	 I9OKjyqo4IhmdYd79mtimW0pQCA32OWUVmvw1sx1mcaQcHdg/vCfGq6JmF4Ffb3A/n14U
	 7ly+xxsL9Dfm/huZ/480G9GHR8vd7m7wL+tk6yX63jK5D1GlB0Wlj5yFkG8QHl0srpzzb
	 tmCyTNCLki55cJYslQe7rOHDfq05hazR85Z59ytQqXZV2SpfFdUUjQIZQVjAFJnI2N9IU
	 qgFBfhFskPPSZE0yd+BjdGK/MuONHzmqYNMLaXCU+JCo6rpSTlZ/73yLs72wiND+ZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MS4cR4yZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96512606A31D;
	Tue,  8 Dec 2026 12:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MS4cR4yZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2051F0092B;
	Tue,  8 Dec 2026 12:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732500;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MS4cR4yZmHosOiU0DZE+JfaGveLSKmAU4QdnSHFM0gRk+ZIzZZbkT9Cpy8cLme473
	 F3rsWoO7Hqgx39OGFPVOcesPEO2U5iOjnuHjyGA05fUBNd0ozLGgdkvptp9yUv9tLx
	 KSeEoZKDZG3u/SSqYlH7TEbIPKdSrIRinQK555URE85eutrp1P+X5NBd9KAcxuBhZG
	 stSB77hGssiKbgJKkAxEwfWYaRG12ogR3jNtDJFBUdpeWyn7cPUDC1tBxMvVMuscv2
	 hA5J4sJ2cekd0p6GZ67LdOUEj/gBPWU6HYIeCn35+tv8mNC5O8FavRV8gDOkExFLNK
	 y7dw3pKr5mvaQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:06 +0100
Subject: [PATCH v8 04/15] Documentation/security/keys: fixup function name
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
Message-Id: <20261208-dhchap-keyring-v4-v8-4-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=880;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=yIHvpiweIAuxxVqephqS1I279bBXE9X6X4rNhWIZIWw=;
 b=/D+hcL85uBqCwV6/EFmY+BgDTPpX+JnqXiSFoW8WqDb5Eq80VvCib9G4u//wGO75zVfBy6Nz/
 ScVIHdxsj0WDPpEhra8rvGZj5doZZZavZK9QLI61BSFjK+hibR0lGRi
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

