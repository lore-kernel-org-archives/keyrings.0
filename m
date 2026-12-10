Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868338;
	b=e6hTPGXEN2tl/B9WziGgzK+k2eM+nKGYaa99fJJCEOCCu5zxnu8tDOcib06osP6HmiVi
	 u+iXOu09/47MFORln47UoWSfBEyxIOqvk40SMTVAnKwrbrM4pNKPsi3WlZ/x+pBX5EVTS
	 5B8Ye1nIHJmblQiqn/mqOSZoZcsWhR1xsGzExO8B9ztDZ6V8cz7jr56rGlr29rJTcsANK
	 WsxH6tfvKEVYlZL2azvmEm6TZ9facx4ZtpgVQwaY0w9xhuamk/Fmu0yRfLSTJTWr0XY53
	 PFnJ6rBXa7hDslzmPuoArwaXynJoGGgm5VhTMbAW9KuWdvOhwnzzd5koVDpUfmBSTjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868338;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Mailer;
	bh=Y6ND8wrd+HMoMuuBqEZHc3Jf9bsIs0kXqgrPUnBXjV0=;
	b=dmSrZ8sl07/XN5lsnLKAqEoEiIPpkHozt1t8NRVH5fd2FC0SYZZLMW8wa8iFDOeMWW21
	 mZTxM8lJrdCv1GOIU+Xnork2znDubndFMeCLpbTGEg1/s0fAB+uUB3s6xlRgbJoY3ytiB
	 pHpsMLmdowf16dHun6lzSyl0UdEdPjrToo+Ye5WUDDr0kQH6w8ykQWmkDELNdCbZPvkbk
	 Dqvl4jnKblrC5fGyz49warYVtcqhmcLT2hhTkzjLMIV/75Z9ywZPo44fh2ei90SLKDVAf
	 P8k3cZK1tTPFuMuPpg7sjYBCVcVQ8NrC9g/ralvLBC2k/cBKB3w5PAaBEV2Vh/AqcOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPKMk1TZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E03DE606A31A;
	Thu, 10 Dec 2026 02:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPKMk1TZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 390CA1F00936;
	Thu, 10 Dec 2026 02:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868337;
	bh=Y6ND8wrd+HMoMuuBqEZHc3Jf9bsIs0kXqgrPUnBXjV0=;
	h=Date:From:To:Cc:Subject;
	b=ZPKMk1TZPDHdh2db44VnKU6Og1ndan/X6qMewfWGABdMBjF9L8BoFaa6LjScEXVwa
	 blrL6FJKjOfZpJJTpn9sKvmy8z78VGuOUTGgHMX/nnNTq769zkCKUEh7nFqB2n2/OZ
	 C+Wu7bmYeIKvsTtIlSmki9Gvg7EWgVXVChkYx5CEikbGGwskMHZP8T7ysM44NKc07t
	 5uXNi0iD5C7pX/GfXJ/tkU4ToYOBiR8myiJmKXu3592FMFJmGJzAfmB7ExwU2DENjT
	 VyN+XyTXm5qCBfjn2vz6tb6qFppXi8lpVl+bLK1gkSHsZXibhir9Ex566Mm/ljoSWV
	 YmzFwOeKcgu1g==
Date: Thu, 10 Dec 2026 04:05:33 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Howells <dhowells@redhat.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [GIT PULL] KEYS: changes for v7.5
Message-ID: <axoI7TZWv5_FeiV2@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: aerc

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git tags/keys-v7.5

for you to fetch changes up to f2ca43e063d16dab1487ac5405476b026d672de3:

  lib: Remove assoc_array (2026-12-07 19:12:53 +0200)

----------------------------------------------------------------
[GIT PULL] KEYS: changes for v7.5

Replace assoc_array with rhashtable:

1. Introduce keyring_is_empty() in order to debound callers from the
   keys internals.
2. Use rhashtable for direct lookups and an RCU list for iteration.
   The list order is followed over the hash order.
3. Remove assoc_array.

Great news is also that unlink, clear, revoke and GC are no longer
allocating memory.

Special thanks to Eric Biggers for suggesting the switch in the first
place, and reviewing the series.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

----------------------------------------------------------------
Jarkko Sakkinen (3):
      KEYS: Introduce keyring_is_empty()
      KEYS: Replace assoc_array with rhashtable
      lib: Remove assoc_array

 Documentation/core-api/assoc_array.rst             |  566 ------
 Documentation/core-api/index.rst                   |    1 -
 .../translations/zh_CN/core-api/assoc_array.rst    |  473 -----
 .../translations/zh_CN/core-api/index.rst          |    1 -
 drivers/md/dm-verity-verify-sig.c                  |    2 +-
 fs/verity/signature.c                              |    2 +-
 include/keys/keyring-type.h                        |    1 -
 include/linux/assoc_array.h                        |   88 -
 include/linux/assoc_array_priv.h                   |  178 --
 include/linux/key-type.h                           |    1 -
 include/linux/key.h                                |   29 +-
 kernel/bpf/keys.c                                  |    2 +-
 lib/Kconfig                                        |   14 -
 lib/Makefile                                       |    1 -
 lib/assoc_array.c                                  | 1885 --------------------
 security/keys/Kconfig                              |    1 -
 security/keys/internal.h                           |   14 +-
 security/keys/key.c                                |   22 +-
 security/keys/keyring.c                            | 1017 +++++------
 security/keys/request_key.c                        |    8 +-
 .../selftests/dm-verity/test-dm-verity-keyring.sh  |    2 +-
 21 files changed, 496 insertions(+), 3812 deletions(-)
 delete mode 100644 Documentation/core-api/assoc_array.rst
 delete mode 100644 Documentation/translations/zh_CN/core-api/assoc_array.rst
 delete mode 100644 include/linux/assoc_array.h
 delete mode 100644 include/linux/assoc_array_priv.h
 delete mode 100644 lib/assoc_array.c
