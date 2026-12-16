Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438923;
	b=5Fk/ew3BVhh0+lFgAMy6txQ6pMrgGJfW8loqTmz/OUCcp5d29Q/sij18uWk2fpwCKcei
	 VS9gfyiLVinuIbXR7ZJXKDsAfjY0Tyd2Ch87GLiWVc4A8WJzADyG4P0Qvh2ULrAe8P9ly
	 Mcu0NZOqQoKuH1CSj3fVF2UvI96B6n+iL+u++/Y5YQYyNpj7Bkl/7l8oD7+3ccrH8k1NH
	 61fFmHp+vuLLjlfINPvbI1QRVc/YqpWgS7y7zCBkHUkv9H12buBE2FHe4RW57Z42HHjYV
	 ByxSeF8Ks5HB/5xRNttjKY2BhclImT+830KGWYMJwXfxd4CNIQ8AVgdMpN2WCr0cnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438923;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	b=WfF1PeWrbBuTPBeVVHYjMnf8TOfvHo/UXEcQ7jfkUEUM5cTv2an9fIme2TqNSMLbI59t
	 EwjPiAOUWEDn7SBJPV3JirPXS3B7Myvz2w5Q4JTAOxhkHAk/YvRLH0HntKW59EXOxc0ko
	 zu9HqNTjYbc5CcvIZy1FQvi8dbybLhypY1gVmi6tUchUxlvN17RVGmOjDXqxKtKqQnEud
	 nZHV8u4sjQjVnEydqSJ/6D9bmsKdJ2DdyCjU+4N4Jk+pH27A2DWTi7lodfcAlF9KSvoj6
	 t4oC2udUo4K3U7uOBjp7nj1nUzfBQ0n5TEmDJU+4DmpxQcynkDr8Bz9Jx6tzdx6j/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecLEkixa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798D1606A321;
	Wed, 16 Dec 2026 16:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecLEkixa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753461F01562;
	Wed, 16 Dec 2026 16:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438923;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ecLEkixab3HJ/5TQViJxd17Xal+I2lN/QFUS4C5PkTqwCUs8ZYblauf65ZBSGQnfG
	 nq/CiuLxMZah23GgWvmUN+30AVmsGnIjbGw9VgtUoT6cBV9dSEq8JFnXfhvsT0VUCn
	 BPQdODcw5j3LXisfe0AK63VAlmS8et9rwN4TuM8f822cAg8J5HLCPy0UGk7Xu5vjlW
	 kSi4XNE/LOpztjVabYOe1lqcaG0dpJdVza8552XyCthizimaem6or5ZeYpV+ekyFnH
	 MPep5kaJ5TD1m21V6Y1RFRDIYo5BwQh3P87j107O6VHD82J3M+jmQIS5VbUczlAsCI
	 PQf555fsDaX+A==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:34:59 +0100
Subject: [PATCH v10 04/11] Documentation/security/keys: fixup function name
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
Message-Id: <20261216-dhchap-keyring-v4-v10-4-2aa8028e00fa@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=880;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=yIHvpiweIAuxxVqephqS1I279bBXE9X6X4rNhWIZIWw=;
 b=d7pNguu256l6ZgmsnVJwwqpx/6O4xb0fU1tfPR6FYwNXTfMG+pAWb8lWVCZ5CUqXPtduKi68Z
 6ZsZ6Gz1hHRBNlmjeM6D9s9pphtRzdaFMNqbff7Ulwsas6khIZswNz2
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

