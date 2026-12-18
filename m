Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598740;
	b=dXkLKFGot/bn7RZZIbHm3Z/Hf9eW+tOD8NiEgqwuEfZ5dxoPgKkZTUJTPKeP3EnpMNG2
	 UQt6f2g5OaTNQNy2cX/VgbaqGJ+/pOPO1qJEn+h9sZ/NGaXAZN50/3G3AjPSsfRbmPOgO
	 YVN8OH8yZ5ZbmlObdocX3WIWPh2bz6eERWvTw1tLc0t6bamfODAe1XuCJIJC6xR7PGsD9
	 e7u2sITUtDKDsgQM3NBGP6OCxdXOyoxk3EUdgIY7kTtH89yiXi+GCRCBDWML0M/a7i8ki
	 01DDMVDvnIbkxB/v6kIo/RmTlVfns+i6E+Nr4QL1RnhoG2WpePtQKMJGaEgYKKFPmjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598740;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=;
	b=fZDkfZzLhp43zsG8y9ua6Z054jdo77d7E6t1IIWDdjaEGByjmVuvkiO/Mkc3QgQ0QRdm
	 1jj8/eR3Mn+f9d3JsA9CxBKUBTk59AERrO0r5hwC0KZaG1XM8FHRiwYUVSYo88J0COxDX
	 wNgATagFJCMVEZkU35z6EnPmngHXtPHEPVae/pwoVNMd2YrsGEqABY1bX9uFihVGK2OC7
	 +Lx5IQIJHBb/2wmTSy7FvLp48TjWvTwyxgoPHtiPZatiCdV8GMo5TdBx9arxnGJoBQXMh
	 RcI1dcZeG8aJ0d3M+WQqLiLEA6OmYMUVN5PV8MuKDirG0Y9aUiv7ixrFYxrK+Cl7Xsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+nqLZfC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E63606A32D;
	Fri, 18 Dec 2026 12:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+nqLZfC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29EA81F000DB;
	Fri, 18 Dec 2026 12:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598740;
	bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K+nqLZfC/lKVUj43f+6tMBWGiA7iGiuJG64Ih/NW+CGIm8oDB7YfI3gSEk9wHIkDy
	 3mXQH3FkOI+Jz9z901jCOYA2SsXZ0js2bP/p+lqXwLShL8l2WxCHDV8mwWxTU25bV6
	 zhIGMlqYQquSAK0olGxoKHwSlTuiK35BG4noGV30LCOxm1FUshrxw32QUv7uQ6JDuM
	 mqVVUIaGo3MOo6WVwFrckFCkB0zKeano/Ba3q0rapHikzATq7TcEBiiJaUsutiTmVl
	 TFrCgY3YuYAWa6UBrM1BEHXUONofCFOFaFbLxjG9UTmpDOhaBBCVxjEkoFvpxpINC9
	 sfChg4CRNPbew==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 13:58:33 +0100
Subject: [PATCH v11 04/11] Documentation/security/keys: fixup function name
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
Message-Id: <20261218-dhchap-keyring-v4-v11-4-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598718; l=984;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=oPwDdtY5KSDwVNl5h580xWIWvhUFvzfea1dVU7RWnvE=;
 b=fHMwJ++rOwXwAQnESWJpMBlURZz/tRYUz38hluC0O8bHyVTsZzLw+igi6ziubgN9PR4LXat3t
 m41z5g8o/SIB9u23KazVUYNEIk9zOKuGOdN3ed0DsKIw3HwcTVMyFtP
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

