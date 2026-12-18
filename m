Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586286;
	b=M6uk/qJNR1YltBPBLF3XeIQuEw7i5PgKhTQLPurUu+eWo9prftZPU7i8zOzie1rPDxpC
	 4GwlMfHbGCBVf9Db2mq/x+L7QGneqNPe2Le6vSqo5Q7mOECOOOk/N6W0rQueNBJ5aW/NY
	 RK1Gk4mrpIkIdHraJtnhcT9pzGSHNHppSgNg4RpyytxVDc/fQV6x+FtRS2Ud3PrWSOCNz
	 mdxUzROhxYad4WFf63PAILYlK4s5+1l2JaoGAOkTn4f2NC0WoJ3XI+EzLdFOrcOUGc0IT
	 e8c10uAoPHJriBHlXRF4gcXI4Qr4/Hxmu81xbj76p5iRgDZ+fxZZqN/SkMAD+yQ9soQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586286;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=;
	b=SPTQhzPaJEYWXx4ZY+87vPiHQzYv5XfLRvQNIev6vPzV5J4yqk52j5XRS+q1ZpbSIRdD
	 w56eGw2LWfA599Yc91gwqH14ZeKKEkWN5g7JdtNLayN944/IgJmzrxV+MelVNdMO4McOn
	 tSZWmFamSVHtdlmpwzruBRvQKIn9dQJSlUl8h9y+ah9nKN873dGx2/VM3tV0whxr4JFqt
	 V40CtVkX24lyfM045q6DCl/IgYNXFOF8UpX6Zrql1HSP25wFWyiIB92sG9/l3z8zwFMA5
	 YWOpgY7K6JgnBfyzU+na0u+OzRjvWabGSpGsPtocRS6gO17rvVXjtKomodRrGf/MYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkVLH55k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0953D606A337;
	Fri, 18 Dec 2026 09:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkVLH55k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F5C1F000DC;
	Fri, 18 Dec 2026 09:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586285;
	bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HkVLH55kQqpAvhm28FRNKJEMoUEVCxFV9BWZEb9MuEg8eajfAqzlBPyw+8MhXbw8g
	 he6ozV9JrusR8jo/NKt+myI23dh8mWGJ/F8XCiaIXH69hA8X2qjTGqo8WmAcg3uzWJ
	 zbbtvshXzoUwEWtRvlzF6gQtTeke6zS9wPnMkbWa2FIV8bstYyCyRoVMRAW9YB9p/P
	 tI9zzlZqiBan5L63VRalblnDj74IIOpFI2xcbRO8ZhK6cljyofDsgcpQHi2c/ZvkIV
	 aVM0mkZgslV1vc8PVyJmw97X3Jb+OtGXMXzbmTzbD7lwkBOe7+ysYUjWBkeghJgXq2
	 eG78Qe+vM9WOQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 10:30:39 +0100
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
Message-Id: <20261218-dhchap-keyring-v4-v10-4-12bb3090bc9a@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Ben Boeckel <mathstuf@gmail.com>, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586262; l=984;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=oPwDdtY5KSDwVNl5h580xWIWvhUFvzfea1dVU7RWnvE=;
 b=tfYf1ISUty/820XcQSDkzqyoKISpNqrWMdYBQTLDkeeuIsBDJosKqys6nZ0nNyfAsfCybm3zz
 5SfNatVjy6ZDZhk+mkRO2/HQppybES7fG+9nTvMIFfOqsyvb7OBUaN7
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

