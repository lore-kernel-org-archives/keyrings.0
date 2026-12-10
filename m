Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939154;
	b=qaDvhq/HEc+1HNo1IbR3I3Y9giOZDl9IZH+4OtHEkarN5JRcl5ZS3nzQfg+qtyinSzQ1
	 IiVR1bTkoOm14VNolcxSi0V+91zX+pI9W91jghxg6obl65AxPhLCwfA/uXyxsBFKIIy4v
	 445swKWOcn78KiaxW4XqJSDriUJBsjaG65VrE3R/MzLM9AWlkUbZY2TUSGTVJditp6eU6
	 lINKzgRub/ice0fa3qO3tzFUv3ZHSiKgX7dnAV+dWbEpcbZxXnoG1GC4DC4L/vR1NiJ38
	 hnPPBOBEGDfir9X1Jrig3A+fsbAb7F4xHUSiM5DXRZ3NX2wmLpTwsIl7qdoBvQNcF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939154;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FpvhUSwB/sGeW6F/qMT8lY6vRgc7uXB5BTP4sGQ4pWY=;
	b=ofIAhj/YUH7X8XOnktQS4BabPflYdF/TmvGyBge+YRkGTMihoQbf0yGOSFqFngINlY2P
	 t77SlOjNryaBnB8gn/swI7VqBDq1r/VjddrfzzAA0fIcEUYghr0JrZBRB62a+1SLAhR2F
	 3aCvVGddG0P4LZy76UpviCBE0q2ozmxu2aPU265bd43rRoEzhGH23TtBS1rkJUStlJI2z
	 H+8ufELpS8Fy5sGmshQUzwSaRbcEI8gs/gxbr4PQ+s5wwIto+0ox1z/bdFAC3e/CVSYMB
	 rAJshBuxmttJImHm8mTNP6kxevYxnwf0hKJ7ET9+r2CDnsVjKIIE5NNduhm4/ZOgZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As5PpZnv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A1378606A31A;
	Thu, 10 Dec 2026 21:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=As5PpZnv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B4AAC1F0092B;
	Thu, 10 Dec 2026 21:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939154;
	bh=FpvhUSwB/sGeW6F/qMT8lY6vRgc7uXB5BTP4sGQ4pWY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=As5PpZnvdWH3uxmWs/prmajt/3Gy1yhJK46BBtRQzcx0lRYxR+CdX4phM2czAEAmn
	 8sYQHLCN+ss5GMjJcH6Iv+a1r2VGLfOyqssL0SnOI97VVVAOa+AgdTW6w/VnDFnfko
	 tk+v8UheF697B+9NNFwX8LGjvCucJS3Z717uCclpkSdpPlVL9isnF/iodVMfJmLETP
	 WvSUEJr+ck3JOvzw/I+ubYngN7BreBnVysOCF16/4jXwXIH5gTZ6snhm6/Wdi0dfkI
	 TXkmCcQqZ+PaChI4vzHLEvhvwBV/hnpvMyBtvD8p5uxizAX6O44Das5TfB5f5seQbI
	 I08dh6y+3cx7A==
Date: Thu, 10 Dec 2026 23:45:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: David Howells <dhowells@redhat.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] KEYS: Refund link quota in keyring_gc()
Message-ID: <axsdjiI9i5S23_1R@kernel.org>
References: <e4878798-3b3a-40bc-868e-951869cd5ecc@mid.andrii.net>
 <axsbVrmWcRZN-JmJ@kernel.org>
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
In-Reply-To: <axsbVrmWcRZN-JmJ@kernel.org>

On Thu, Dec 10, 2026 at 11:36:26PM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 01:21:59PM -0800, Andrii Tereshchenko wrote:
> > keyring_gc() drops links to dead keys without giving back the
> > KEYQUOTA_LINK_BYTES each one is charged, so the keyring's owner can run
> > out of key quota even on an empty keyring with no links. The charge
> > stays with the owner also when another user made the links, so a user
> > allowed to link or write to someone else's keyring impacts that user's
> > key quota even when no links exist anymore. Recharge the keyring for
> > the links that assoc_array_gc() leaves.
> > 
> > Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
> 
> This sounds legit. I'll check this through once I bandwidth but only
> now I can say that because the commit message alone is enough to
> makes me confirmed that it is a good use of time.
> 
> Even in the case if the conclusions were wrong, it is a good use of
> time.

Be free to send v2 tho (Sashiko issue)

I'll look through that once availabe at some point.

Br, Jarkko
