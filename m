Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788181;
	b=LSVndicdVP8QD265Ks45KeopO11R7BSs/Her0NsouEZGgBudn8nVmlX6G/5ondvn3c90
	 u9mtmPtmY2E2s+X6Gvx+RnszOZtJQWc7uBTS45+JshcM0dE+SK649llkoQq8lx4J3Rg0r
	 +pX6D6ntQrRZjslTUsVqekH51x+1Psqr8J/on18/tzxRN7QBhGqVxKoOkDhg/faeTatz0
	 5RYCGas+4EcXsoSrr79K+W5Jpb/NMyUl4ZPNHOnH+xYjOXSq30lgPTB9mPIE2LUfpCJIF
	 uxrAY1rxjyjvhrQgE8dD0f0+vj11JG6dA6sSl+wkiEIw8XEHXcK1IEkAey5a2OZHr/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kz1gAxxp6ryF/V4V300jTncNqsNCAY9JqwG3SB6xn+8=;
	b=HEJMGt2JXnur7SBu3yuS7dRzL0nI+q3wC/xHsrGnNa2IPZgl0RqksLGY0628w37BEiJK
	 DNQnxFNZVWhuutGTey9MVfZCHS7QosrJt/H4W3gmqzoEzDGidxuR+ohahHNfVLi831M/q
	 TOJKz0p35tmPGTyyuR1ByVidKl0byjK8SVKnpBhUA6KfoPNIW5x/9bG15KJqPw9pQmJnE
	 TPsgcNYL5kdWnP6X+TvvlcpED27pOTTkMrrJJbEOihn6XF2SmYTHnseoTooPInBOYSXWG
	 6y0FNpz2Bs2RL1QiYgII52Hsob3IHon1zvEN3cbZkjNO+eVtwebzYkCbeUW64ylHtTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk4ZsdOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EF7606A31D;
	Wed,  9 Dec 2026 03:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk4ZsdOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 358C31F0092B;
	Wed,  9 Dec 2026 03:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796788180;
	bh=kz1gAxxp6ryF/V4V300jTncNqsNCAY9JqwG3SB6xn+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Uk4ZsdOm0tBslR4jhnarhFvObpcR2wrAvrekafnsPxYX4sF5AIA77IanBmVrS/66v
	 +HdWtWzjANw0W4hz1c1UyXRvt72NbEwkhYYYsfIYG+8vum8v91JITKwA4c9dB93aQ1
	 zoPF2lN5Vm1n45SFyvx2DOe6zJeOOFd33VmSuzTyTUtnPI3LhL33b04v2ICMcQ2pJH
	 99n1IilGTd3pBRBrEOCdlh+fDpScVSf6ohIDF9m9tpl/zTa0cccPeE4VHgqqofN/1s
	 swGcsUxKedwG3+ClheqEsbER7e9Th8SH3qaFmfye3zEFw30vvNgjHQDqg5QGf2xTr8
	 BSc+M53GHWZuw==
Date: Tue, 8 Dec 2026 19:49:38 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Martin Belanger <martin.nvme.dev@gmail.com>
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
Message-ID: <20261209034938.GE2380@sol>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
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
In-Reply-To: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>

On Tue, Dec 08, 2026 at 01:21:02PM +0100, Hannes Reinecke wrote:
> Hey all,
> 
> the current NVMe authentication code is using a hand-crafted key
> structure; idea was to have the initial implementation with a minimal
> set of dependencies.
> (And me not having a good grasp on how to use the kernel keyring :-)
> That had the drawback that keys always had to be specified on the
> nvme-cli commandline, which is far from ideal from a security standpoint.
> 
> So this patchset switches the authentication code over to use
> 'struct key' to hold DH-HMAC-CHAP secrets. User-facing interfaces
> (namely argument to 'nvme connect') remain the same, but the key data
> is converted into keys which are stored as a new key type 'dhchap' with
> a random UUID as description in the .nvme keyring.
> 
> With this I have updated the dhchap arguments to 'nvme connect' and
> the configfs interface to either be the keydata (ie the original
> interface), a key description, _or_ a key serial referring to a
> pre-populated dhchap key in the kernel keyring. This allows for external
> provisioning of keys and avoids the security risk from having to specify
> the key data on the kernel commandline.
> 
> The entire patchset can be found at
> git://git.kernel.org/pub/scm/linux/kernel/git/hare/nvme.git
> branch dhchap-keyring.v8
> 
> As usual, comments and reviews are welcome.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

This seems to have left most of the things we discussed on v6
unaddressed.  The cover letter also omits the real motivation(s).

- Eric
