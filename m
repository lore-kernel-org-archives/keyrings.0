Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609141;
	b=M38EZJohBGQAjTX2iCRPTE/Copir6fkx1bXkB9Aj++YeWrVS+ReGCkyi74fTVy76C9Jj
	 nmUz4XWYYnU1pSqe6Q8K9vJMIyjWL4cvNQTDtdrB1pYahckJp1GfwHx0YriTgIUaxTRDr
	 0hnY0XzDqdr+hlVWcT/nPSdwrVBcx6jq7f5XiSzyK5fUA0wHbzmqu22eBMuRN/6fLGbJ7
	 9e2CIf47uKFBqJFYq+xlSrycbszGckY4YSREp2IhPXAdQMoBA6Y0UGTRGzZE3G8gVPQfC
	 bvjv67ukKXLdzTXIAOW8FD3YRi9t7BZ6t5ANdzkzt63tQdvSY+3adjXhAqGZvTpiZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609141;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=;
	b=JG+jyvQD927/XmkJOgKgJ+U5bFd/UmPOxHm7pFsj61nky6rZZMMKTDwCTmeqqy4VRZSw
	 JE1vHPlkir3+QF7UVOMV+aRLPSpCBRLi5y1x7323/ozOW2aU3atKFgjAV3Z+tRO0fh3DO
	 RaM2ONHSIxkls15z8LCsrPhUitSyEoGAkoSniuzAValkjzGPpZV0/b2OlgwDCb7tdUOIu
	 7C9EbCiHHDpmMYiyMCyOlmPv5JpCklSzfRIt4jJ6KYdQ+e09Mu7SkibURlpP42sZEDv5b
	 oAHJfJ7vCN47Oa0pjAZ8HkI6WfYcazc+AGxuNe7I2lJhsFZ5u5IEHTHGHP588uMUtSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4MzBv91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E57C606A32D;
	Fri, 18 Dec 2026 15:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4MzBv91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5521F000DB;
	Fri, 18 Dec 2026 15:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609141;
	bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=G4MzBv91OO4MbdIZBSZGcPGite7Lm0e1n1uJ3P+iXSkCWu+zS/dosT4lNZhc+ZXaN
	 DDGL3lznOZZZlEIxjCwfdBfVsX8wxoyVc11STukSUY4/BEzAZP8Kzs/vospa6L4LUU
	 iuoYVz4WomF/9Q7Z+A+Rlf5BTvOiaduo0K69/T+4h8MUBQUvMCfCEs0xSS5mkeH7CG
	 1k+T7tKn7RoglC2KzANpX1AKu6j9S6Jp6+d3jgmrHLcInFtC/YTvZ9tambimK6wGva
	 UAw8h5Ti086kwx2djYj16TGDsxdPmOb/WN4+8eZY5XQOCIJdTOWgF5FlZhEJZ87mrl
	 21dBrXJ3JInRw==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 16:51:56 +0100
Subject: [PATCH v12 04/11] Documentation/security/keys: fixup function name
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
Message-Id: <20261218-dhchap-keyring-v4-v12-4-e6c531595986@kernel.org>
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
 Ben Boeckel <mathstuf@gmail.com>, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609118; l=984;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=oPwDdtY5KSDwVNl5h580xWIWvhUFvzfea1dVU7RWnvE=;
 b=Q2S387fclbVqPDD9H6eScS+J7m2x2KBSxr5RYDZzWXnSC2JtucqPWY9NkwZLkOwZazmNq5UIr
 YZ53ZrYbOp4B8l/lG0C/ZgW7sKdUp6qUfAdnyCDY+DM4Ktw/i6keajK
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=

The function is called 'key_validate()', not 'validate_key()'.

Reviewed-by: Ben Boeckel <mathstuf@gmail.com>
Reviewed-by: Martin Belanger <martin.belanger@dell.com>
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

