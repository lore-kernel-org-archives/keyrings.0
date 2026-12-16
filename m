Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435504;
	b=ey7GqJvjVj7w3qDOgk24xj8a+kfde+IEf2Zb+tWFaWXLFaEQZuHNnLHyg5nDJQdCRfcu
	 Hj/FONedMw5P2Cq3hfClVeq0Sf6WKVHMyUo6jwpqJFmfb3pg30VXVinVXUG/Uzgqfj1uL
	 T8bIbOmdjRJY0Eu6fVDfW8OVq2MBamoJ+eNGXtY0ueZ9Q0L9GSzpWKv6ceJ0L3C9O8Gbd
	 Jpce3hBM/OVOd8Gt0kJtSqIY7STBE4iVY656OzSMhfUGCbLPKDX9YY2M8rRBtmJd7pvMH
	 SIwLftkt7wppQNsreT8NdjY33HhDbgKrKHhvY2PAccL/lO4kCK7ZlyA+OS2o6Y6lYdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435504;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OhJFWG1Z6gS7duwPPyTt5yQumds1wLPvmOBB8Vy+L0c=;
	b=fF2bDZ+q9CflRkBaQC0/mBlJ/2rMouVzv8PUyGDBEmq8AV0R99nNpFexURDQhto1zit/
	 R9Lv9JWojvmtWSN+VtzGYPrx0o/5TncTe1Bl6VEzsL3SbG6WohtSRBg+tjKWjHQRrK9tp
	 trqkgFpEqesxVbS4CX8E12gamA5/4ZqDXzNZ4Rrn0FC6TqShayQKfLTMPyYdOQbhv3HeL
	 GQ+5zKofsGR09ejZlVgigizuiPklIHbZ7Fpaibg+wi+vVJ2jvcsPacbdMaKzRZu2uD9QL
	 q9pa7toj1Aysj8mJ47ci+K5Fwok5e61ubnO5Tu5yMCRzBycnCnwjwbPQcZAI7Ug8d6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oet5sjFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 64EEA606A320;
	Wed, 16 Dec 2026 15:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oet5sjFW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 847AA1F00936;
	Wed, 16 Dec 2026 15:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435504;
	bh=OhJFWG1Z6gS7duwPPyTt5yQumds1wLPvmOBB8Vy+L0c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oet5sjFWfK6DWq9TUySXENo01mFW1JQq9fonFa8dEhULQN6K16rA09gpk2GcFSze+
	 3BG57jXbYZixIIKsBd1yIsMpXjtmbxzNpVbr6dSnHTrFrncCERi5gEo/TSGnd+eFvO
	 7btbwiEnsMbdWeW6MCnItldT/0s+XpKZbcwEON5kMAktqFhPnuVmwaLIZdYivdk6B6
	 +LGfJXx68oTvp7d/+FFenz97PWkhhB+6CyPYmvc94DVxTpk3UVC8m3VfOeuPLfjx6A
	 dUAvgcBw+/gC29zEA2Q/ArcKfLs4XQwezEmvN93yw7k9fq+82rUTnak/YmNJKStxd3
	 4dPfO580nywUQ==
Date: Wed, 16 Dec 2026 17:38:19 +0200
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
Message-ID: <ayKwaxW4ZSkPc6tE@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-7-6fa48550137d@kernel.org>
 <ayKvMc_2DtaacWAn@kernel.org>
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
In-Reply-To: <ayKvMc_2DtaacWAn@kernel.org>

On Wed, Dec 16, 2026 at 05:33:10PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 16, 2026 at 01:04:07PM +0100, Hannes Reinecke wrote:
> > Add a 'dhchap' keytype to store DH-HMAC-CHAP secret keys.
> > Keys are stored with a 'user-type' compatible payload, such
> > that one can use 'user_read()' to access the raw contents
> > and the 'read()' callback to get the base64-encoded key
> > data in the DH-HMAC-CHAP secret representation.
> > 
> > With the upcoming keystore rework each key will hold a
> > reference on the associated keytype, so we cannot have the
> > keyring and the keytype definitions in the same file.
> > So implement keytype 'dhchap' in a separate module to avoid
> > circular dependencies.
> > 
> > Signed-off-by: Hannes Reinecke <hare@kernel.org>
> 
> Great, you go this i.e., it should be along the lines key type
> dead removal compatible way to add key type :-) It is something
> I did for v4.5 timeline but decided to postpone v4.6 because
> dropping assoc_array was enough for one release cycle.
> 
> I don't give yet r-by, as did not check the code yet in detail
> but the basic package is what we want.

I take my review comment also as a review comment for my patch set
because it is good to document what we expect when defining a new key
type:

1. Own LKM for each key type so that it can be bound from keys.
2. If a subsystem maintains a key cache of its own, it ought to
   drain that before phasing out.

Br, Jarkko
