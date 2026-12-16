Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435190;
	b=Dq+EnK6erjyesyw+23n5Ns4T4Qi1WoOaMYQDUivLc+SaU2TGJdQ4iB59wkjNWuA3lZxx
	 yCMsh7lcknlva2aQYksW2RbBTDWIOEFd0NtWZZbIFB9QcrpoRr4MLT0Gjqlx9A9SCCdvd
	 NAL3Dt8tTHV8+f4plRMzKITAo1/vURzk6YqDTqfj2BPNaIIb3BA9NnsvbSW+SdH8l3FMn
	 K4WG1JyXhCRbMZyVWB/+mXxil3r8P+PlGEbGcmeBf269JcAunc0K+qngVtqs9h1KzWkPI
	 dwkHsLQZuPG3jCy77EbFZvLD/CY2C/nN63mvycQNE9/lVhB2lL9laK1esRvBasfBIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435190;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=N+qeRtmKzDz2y8Z/hBh0XMwJhRqLsjhDik7p54VIuBY=;
	b=IAl8cmSPsWY/yP60n9JDIoN/m3hOfp98SyiZ8OmolLvEuYKWdqjWyyOh59ifQMgROWth
	 pOTXaQnT+jbXNz+BcBw+gmM+3K51VTHb/RbO2J6NOG1pYYAKNhKAVy1IagvVVDKqHr7QF
	 8WkBMraMcR+L385aKf7pqn1tidnTAvdG61PISjB20FFhCIACsxClAq8atqK/PMdpbidzU
	 dOmBdtkSxIiFitLMunJ1AzF61Eo+6u1EvKTzmUB4jQyrgP2nzYLLK0TvpZhaDXckyJF8R
	 fL9/8SS9xKTGOLrJSqrRDavAxMwzkB5bysBc7bFD3sthtip+168wdqSJQxLQF04wstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LthvA+ON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F1EF3606A31D;
	Wed, 16 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LthvA+ON
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 43A801F00936;
	Wed, 16 Dec 2026 15:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435189;
	bh=N+qeRtmKzDz2y8Z/hBh0XMwJhRqLsjhDik7p54VIuBY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LthvA+ON+kb93pgy9gkMHiRQlHjGKu6Y2UqpTa7TGbNlBlXEs8xgeT0nFTyC3gfbk
	 CDEdYG2x8HnxK+Z+7iz7aqigTXS5WpnjAjEkRBOyZ1H0IpRlnNdwzRk9Kfe0ceJ59Y
	 +4ncFJOjI/2HK9LS1YHW2vcmyaTtavtpXuZh+BuEd6F7MpuS2aeWB7ZTw64OwtujEP
	 +Lw1zDf2jBZYmhF4e0hesMR+h8NMy9Xw7CZuz/jOjdaAg5k1jKuw6pR5n8kj+0i3wD
	 zfsiUHpZ2NvAaRcgwkESK/qwRomemVvT8Z4qZIDoIvgVOrgEniFTnSW15xz9Q1/Pht
	 HDMRMljyT4Nxg==
Date: Wed, 16 Dec 2026 17:33:05 +0200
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
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH v9 07/11] nvme-keyring: add 'dhchap' key type
Message-ID: <ayKvMc_2DtaacWAn@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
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
In-Reply-To: <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>

On Wed, Dec 16, 2026 at 01:04:07PM +0100, Hannes Reinecke wrote:
> Add a 'dhchap' keytype to store DH-HMAC-CHAP secret keys.
> Keys are stored with a 'user-type' compatible payload, such
> that one can use 'user_read()' to access the raw contents
> and the 'read()' callback to get the base64-encoded key
> data in the DH-HMAC-CHAP secret representation.
> 
> With the upcoming keystore rework each key will hold a
> reference on the associated keytype, so we cannot have the
> keyring and the keytype definitions in the same file.
> So implement keytype 'dhchap' in a separate module to avoid
> circular dependencies.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Great, you go this i.e., it should be along the lines key type
dead removal compatible way to add key type :-) It is something
I did for v4.5 timeline but decided to postpone v4.6 because
dropping assoc_array was enough for one release cycle.

I don't give yet r-by, as did not check the code yet in detail
but the basic package is what we want.

BR, Jarkko
