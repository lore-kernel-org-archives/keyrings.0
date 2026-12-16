Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426882;
	b=PXgevcu42WsMxBVTS1TISsZNiA6m03Cruo/Obp0b3sQfy3LlFb752kpPUsCwwiZeWo6r
	 c6sIL6LGL/OdTZbc8WTsul9V8l06cZiuM7NpeQ48H26XRN4p2m122wv1lFz42R8sCbWa5
	 FfB89poGH3ULv10SpLH4TjWYgnXkyZkpQxkmTFphrGJPJu+232sKRyA7wk9l5f7+BRuyR
	 nTwj4/cjI5uwWAMzU2+era+rzBn55h4xpSnLy4B76GhXXpQYR4CbLSji+cCwK4ewGw9Ox
	 xbBhH3beMvK5BJTWrD51mq8cLSHfMFWu61o8BCRIMtKiXDfOYXsuPV4nscAyhlQbfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426882;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1wRUhOQgwo7MvPrO1+ogTTJcfuCcdVC7Hnx62huGmmE=;
	b=qYzjUVc1KiENnUVNcLbX1s+fUOuT4PPhi7sFcVCpkWr2NZmCQ7/lcBtf1QS1rfUyKf7m
	 0tOLi6o8L26irfeWjjehGb+3rJ0Y/xz5Caj000pdKsH1e6UMZ2kOh++1qlCZmYlue8nz6
	 ec5ss7U2brUbjsQzVumEKZMHMUKvOShHyuOnIuwlmE42t4SfB2tPFsanI3k9NHS2tH+Or
	 wfhRHmldKHr6FsnzoBHfudzXXroahbzbCI1bhS+V+cYAgQA+antJmYTgCca2RZ/YJRRmp
	 EFtzXOhsaz3mmUWt34Xe2sIe4gEKw/+YESLLR9cWtOjLxV7KvpYZDqW0Ec2bC88L4Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YTv6jqCa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8B6606A31D;
	Wed, 16 Dec 2026 13:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YTv6jqCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BFDC1F00936;
	Wed, 16 Dec 2026 13:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426881;
	bh=1wRUhOQgwo7MvPrO1+ogTTJcfuCcdVC7Hnx62huGmmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YTv6jqCaDi4aEpmxyYO5VH8Za4ED4MIzkPwv7gTzwBbusQoLf6Ls0BJx4+tMov7AM
	 znl1DUX7CiGSIRLH2xflHDwMR/BNleVRmpI5nb+p1EQuHUC6h5ROP+SJNVa1Ttfc2n
	 hP9WAjxytBX4EyuDR4bbxR1K9qSoDNW6FljsGZLg=
Date: Wed, 16 Dec 2026 14:11:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Volker Diels-Grabsch <v@njh.eu>
Cc: stable@vger.kernel.org, Mimi Zohar <zohar@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-integrity@vger.kernel.org
Subject: Re: [PATCH 6.18.y] KEYS: encrypted: Add soft dependency on aes
Message-ID: <2026121600-relax-ageless-052d@gregkh>
References: <ayGJVuk8EZ_9y6We@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
 <ayGKzOJxIhg_xBmg@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>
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
In-Reply-To: <ayGKzOJxIhg_xBmg@6153f789-1cf1-4ca3-8cea-6fa7ae195a8b.njh.eu>

On Tue, Dec 15, 2026 at 07:45:32PM +0100, Volker Diels-Grabsch wrote:
> [ Not in mainline yet, so there is no upstream commit id to give here.
>   This is the 6.18.y version of the mainline patch with the same
>   subject, to which this mail is a reply. Please do not apply this
>   patch before that patch has been merged. ]

Please resend this after it lands in Linus's tree with the correct git
id, otherwise there's nothing we can do with it.

thanks,

greg k-h
