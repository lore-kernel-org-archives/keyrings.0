Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600380;
	b=JVVJ9/67ikpC54V9ma7s8WSLzzH0R/pzMhyDJSqlKLewq3ZWETrAJ1llk2HLWQcZuBTS
	 tgGe8FsMYMSydlpKmGe8pPZdsWGm4vkmdgK7wxtSJ0mVXZqdzsTXRcnMxqsaGXSzoY6gV
	 71HmxLqLelgApUmcLALSmPpkTcA9sf6o+v2ltQj0RAUCl7rbiHfwfJAdnJjUULYdoL3Su
	 7VONFuO8GJPw7EM2N0+Kn7DhLndEWc4KXoR9dEflHL7qS9QvpSh86+w4KyAH5S/YSDtG/
	 TL+vR+8pw6mACf5UwhRf4FB3PAZtwAI7K5nAPURg/OqY9JCmlcHArrfPZVZY4d+SHqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600380;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sjIJhx6X2lneotIqjy1KNPMcRQzVOM+brE3vMtcG6HA=;
	b=MadjIWKw12RH7sIPvMkvHWYunyo06VpUq3Dbs5qjh8yvQVwWVs3yVGvTbhqfUUyugBdL
	 DSrNyRk2u9z2Xayl7rtKENf0GwpBwK9090SYlzVfQHA7wHP/MRLVSyIgZG0FG8Utf08ry
	 T48vALkbxp6KdR1ZQsBGc1WCggt+9aTN2UT1WVOCWxOjdW92SCLwqzmqS0fQhwlY4uHoc
	 Py/SA5B6CgXBTDWy7x870EK8ltYNEqdUz5PiJGr+ySB1mw8ApLFs00Mfg8w10VQ7/Y3AE
	 7MJ/iMg71QZSUhY3NigSOkzLuj8Ze3mAXDCl/ABeSzlImG2pqkGeuSyARCNE9qCQzlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at1w6L8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C953E606A333;
	Fri, 18 Dec 2026 13:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at1w6L8k
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EBE8A1F000DB;
	Fri, 18 Dec 2026 13:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600380;
	bh=sjIJhx6X2lneotIqjy1KNPMcRQzVOM+brE3vMtcG6HA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=at1w6L8kqll4xT6z102PFz/b5KEKaHBZ1oYnH8cGc2lOyx5MmbKoC0C0qcmcnyh0x
	 bhQUnFwKC1OBXo56Uv8BQvbAfIjCgWwFTuL9HlPyjryvXH2ZTfLhhfXdxbTtvEcK9H
	 Oaq86VTDwAj8F1Z6Uc7RwcnpjsYOAKamkSL1jQPYul5bOfUvXHItpWD/XJUBAKHrW0
	 30lBjg2KKIqbpI/6JeVr8Ksl5DNMRyYGkD53f90OZA5nkSADVDvPsXfa8WtA0WxsKj
	 a9IikCuLbh6DVlMQb2XTwjVec6AxwOD5+KgH2Zym3qlr+csUlXVjEtyo7tUb3yMCqN
	 ztpprnA21vNEw==
Date: Fri, 18 Dec 2026 15:26:16 +0200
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
Subject: Re: [PATCH v11 06/11] nvme-common: Separate out keytype 'psk'
Message-ID: <ayU0eJAYQuFHM1GT@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-6-4f55c49de35a@kernel.org>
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
In-Reply-To: <20261218-dhchap-keyring-v4-v11-6-4f55c49de35a@kernel.org>

On Fri, Dec 18, 2026 at 01:58:35PM +0100, Hannes Reinecke wrote:
> With the upcoming keystore rework each key will hold a
> reference on the associated keytype, so we cannot have the
> keyring and the keytype definitions in the same file.
> So separate out keytype 'psk' to avoid circular dependencies.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Fully approve:

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Not yet sure if it will be v4.6. It's the earliest possible version.
I'll likely do a check after holidays where the subsystems are at that
point. All also depend how windy LLM storms are early next year.

Yeah, and also give subsystems time to adapt so that there would be
as few as possible at the time. I think this is even without those
fixes more stable construct.

Br, Jarkko
