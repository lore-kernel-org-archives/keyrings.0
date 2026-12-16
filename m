Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447080;
	b=rL33igLYPSNQ5SQKPPxcCZG1oD2NzbCp6th9m5vvkeMoGfg/IW5tzThcf6wf2kNLK0M+
	 yUwstr+1p9JbrqEj30ecyE+a71+iKzoASibO+HNoSAbWyzFQYmXRO8gD9cdDN0R/x2LjZ
	 IIDRWCasLjP4mr2oG6c9zOtotvIq691vf3qyrGo142BnK92JIgGOzL+abB2GGfPMnZ94P
	 iDpZ+d3QLetCh9OmzM/wn/JUc69XqujQeZLEMMa4oex4SxXngxcClrwDQzMRdwc+Zwbch
	 74Kc7SSR8HZyXpH908Ip0tJCIiGsriKJ76dcfrxWifs3SmKvGmRyiMBTM4BfkeXYQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447080;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DiWYLx+GLT3TzTsvrJDflYUhc+e6y5i+cogrLNaY7s0=;
	b=AvOR9D0sq6qOOx3SCYk+3Wcv3OGH1sbkXmW98IxvQc4WYVIYk6xtHGJYruBzouy0l9qQ
	 KcrupP6YHkJHIY4cC/OFqFwvFcNFVNoYK+B6RsDy9bSSSZzAq7cvozzmKVnp7dFoCvTbM
	 W1AyY/xmJ9OjXmD2uZDuq9Wg3z840W0AIolIZM8HiAsO49xf5KqQtD0PvXV29pfAFYY1e
	 bKKTHZ+wZbR4bPC3wkYYQ4wJ3tGORlrUXEsZNkIrzUfhi+77anLkuixzcvHQn4Wir4jYD
	 7yStkKwW2f7VtSaCLjWk05/AzuEhI7W9KTKhCFL5VxBZIQamco3OAXoaPKVni3JbS6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew5hbMcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 13141606A31D;
	Wed, 16 Dec 2026 18:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew5hbMcT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 527BA1F00936;
	Wed, 16 Dec 2026 18:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447079;
	bh=DiWYLx+GLT3TzTsvrJDflYUhc+e6y5i+cogrLNaY7s0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ew5hbMcTZ39yaPWRjx0xPAYRRI6MW4eAPP57vR4vlDkRmAZZutdW20r7hvnHczSjt
	 ItrSPEt9UGX0z5SzQ8MJmP7GPmFr4m4s2lCtdefgyuWdgN+zWgB72YlLSAl1vx/NdR
	 7ILBi4BBLRbUmD8nv5wg5luar/10ErSfQA4MqzAIL2i61X76Ri3mNz0yhlWkogkNLT
	 dkTPU3QYVgRgPaOw48u+ksXVvZbmi8VMhNk0+6+PBjnror9FAxmTLPpcG69A8CSB/l
	 0I+Pmn9UQPkaWFR9Xb+IQvcjC52NqzGuoFGoF3Ho8ctJvVdGQHUy1jWqz8hqPdE+jr
	 ILZkecH/6FDkQ==
Date: Wed, 16 Dec 2026 20:51:16 +0200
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
Message-ID: <ayLdpJlY9-oG9S82@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <ayLcjNY4B3mUHORX@kernel.org>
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
In-Reply-To: <ayLcjNY4B3mUHORX@kernel.org>

On Wed, Dec 16, 2026 at 08:46:40PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 05:34:55PM +0100, Hannes Reinecke wrote:
> > ...
> 
> I think it would make sense to support provisioning a dhchap key from an
> encrypted key backed by a TPM trusted key.
> 
> This would bind NVMe-oF authentication credentials to measured boot
> without exposing the plaintext secret to userspace during recovery, in
> the not so distant future. Near enough that I see this as a bottleneck
> in the current arhictecture.
> 
> I.e. topology would appear as:
> 
> 	trusted key (e.g., PolicyPCR and PolicyAuthorize)
> 	  └── encrypted DH-HMAC-CHAP secret
> 		└── NVMe authentication

I think this why it is good timing because now that these patch sets
appeared at the same timeline, this possible future bottleneck was
identified.

Otherwise, I'd been blind to it because at the current state trusted
keys are not that useful, and I get the lack of support in these
patches.

Br, Jarko
