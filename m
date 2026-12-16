Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446800;
	b=hyjwUsmBkOI5O9VTEXR7LpqinfW7VnLszaPsLxF21w6e4iq87sT9ChROnaUiyQ8HskXX
	 4juH4u2V6Hnv5muMvhk3YuwdMiZa0L/E3i7QJ1fdxKhrzzX8uQBfe071p/H7iRO4yScX1
	 PaZMa6hIeZeFhvneJb+pPkhP36V9+WhkJoSLuJ3lHp7ABSzLtQDjKhwvbb+4vE7oKVVnr
	 AarFlMfIwfSB0bQDbYek8+gn82ilrd6EtL1DJzGdAHAcVDifz2akpTgg8XHV7eOOwRtsD
	 EXB9zM8CnfSZEuPYA1oUykhkFoTrpHS6UxTUsftZ8EwCLXD7gQHed8+4KAgDY4y6hyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=13UxcpFatvFJFbG+tu+ZfV5+zVLx6aawz2OPcqGoXn8=;
	b=ra9c9yNaygUTQjW51Ie0VCaDBTnKt/zjcYk7Z1WU56nGAowrPjzjzcAd6S+pRtlYJnlD
	 wTIDC0SfjdIQ0lVUonqXubLO8vrRIfi0kHSUWqxeKVsvTcDE3+CbL90yru8PiUvZkHUiX
	 KlDyCuX/eYJPLg4KYsOuoLtIXcxpp1lv3SjwZJOskWRKtHg0C9QbPNxAjqO/AbM21Aild
	 mMldYdmGIW5xDBqNB4Q6jNtF400AcKurLtTK7Mr/Q4KGsvxJ2J8kU/G+8Jna6KkXq0AXi
	 K1mCQi9I8Y6FbKtXNE82dErb2K2EfXt4HX+OKlIThV+Dpvxl2+WTxpVNlN95nWP4tnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmuwGY7n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BCFFB606A31D;
	Wed, 16 Dec 2026 18:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmuwGY7n
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 191C21F00936;
	Wed, 16 Dec 2026 18:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446800;
	bh=13UxcpFatvFJFbG+tu+ZfV5+zVLx6aawz2OPcqGoXn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AmuwGY7noysNfN5uZu+8TLJK+xFOg+S4GLmGSEsMsEEaYExBl9BhGs7iSLQBKj7Yl
	 sh1MNej/gk/HuXOQHoSauxTcO0y+LLQ2ZljI07bBBrl4cUIWfShxT/lQHww72dsmMF
	 lsntjtvTptC/vbbU6Y5DQoTjfT+PulnClefQjYQcSowVgBOlVL3UH8ISKvqxSZX19s
	 nGTVOKIeSkgvj4VJzxSDudnakIUrnFuJ5/5dC0dRMTJiILke85IxBfkchIdFBAeryI
	 9TzTVMYSiAaEfVHpG/nYHGZSHsq/O0zQ51cWCcu5ws5EUZjHvHCouEbJlrB+GSOvsi
	 bDXPxl4q2v6Mw==
Date: Wed, 16 Dec 2026 20:46:36 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	Eric Biggers <ebiggers@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Martin Belanger <martin.nvme.dev@gmail.com>
Subject: Re: [PATCH v10 00/11] nvme-auth: switch to use the kernel keyring
Message-ID: <ayLcjNY4B3mUHORX@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>

On Wed, Dec 16, 2026 at 05:34:55PM +0100, Hannes Reinecke wrote:
> ...

I think it would make sense to support provisioning a dhchap key from an
encrypted key backed by a TPM trusted key.

This would bind NVMe-oF authentication credentials to measured boot
without exposing the plaintext secret to userspace during recovery, in
the not so distant future. Near enough that I see this as a bottleneck
in the current arhictecture.

I.e. topology would appear as:

	trusted key (e.g., PolicyPCR and PolicyAuthorize)
	  └── encrypted DH-HMAC-CHAP secret
		└── NVMe authentication

Br, Jarkko
