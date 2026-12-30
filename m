Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595708;
	b=wSVyjL0o7rxhG2iD/C6nuM+2kMkqGEPC2mRCa2D7iQL/iFHcjkf2K18BebDv8wTX04n3
	 toR/a4psLXza9c7FNe8HqVDfNV+wvb+FnfBJT5I0jiT4BPWTGLpnJ5uVY/hWtecYWu7gJ
	 jN8DUa/RQoU1nRB2pXC3+ZF+9aeAOuouSNvI+CY7P8HQsSL1Wvs7LlYJpkAg/bTPvgnpC
	 EWHf/9ZXr4icwT7GldYLmNzh+5jJS0HBLy0wTYGug34hkLLu8fwZyg2iymkY9eatZOrg7
	 eyQPpNl6mbFWVDRWFgASTO859Yl92yvvAAjMa23ZJL9kIo/kqldnlM17zsU8nYrbZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gA0Nn8w9+9Y8uN/7E0q8UPupxrKQ+91Gtv0175MEyss=;
	b=psf34h9kU1GEqnN4OxnRl2KcHWmqVLfxOcvxIusXIbesz0jyyBaDSo9MFLu+qmzpxPcf
	 /4b6blzOfvMI2Pflm1vtmvMwUDmjURb3t9OrYKDStJXbHmvcL+nXczcuxHjshcf1Vn9Ib
	 54tGkcc5BkI6MYNYp+hNF4h/C2X7pKkvl2wiq/bQC19mLWfVHwEEwmF+K7LlpG93ua4si
	 GLjniLiUeVX/cf8WVJPNhv2Zdmy291hwoVes8osgwoLg55WGLdWonpg01kXjKi6OE/yrj
	 LtDrfhHtOVO7Jch/KpJjPoIz902qcrgRVXYUjn3Tf8qfW+qIelz3SFHhNklpA0nUlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbiaQcNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 390BA606A682;
	Wed, 30 Dec 2026 01:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbiaQcNb
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 41A751F000D9;
	Wed, 30 Dec 2026 01:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595707;
	bh=gA0Nn8w9+9Y8uN/7E0q8UPupxrKQ+91Gtv0175MEyss=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BbiaQcNbr748oKb4iMnj0uUqlouEse7NFInfRT9pV1bqi0QhMbNGDicA4BN0MLEr8
	 +LJc8AykmDpYEoL3CNMxXEJqwrjBRR/vxs4+pX2qx/wb2IvywoAIWIvUD8W8cwvIFr
	 SAanPOM9BuWf/apb+jK96h08j3AvyHGVE8ZVtlMQAJpTgKC/qYpkKbvpYxMSlUgOpC
	 qjpOh216SaBEVPQoB6Lnjx4kYfAy5tdRUKnCgL/VkrikzhMOsBTprQDMVIvtIud70c
	 4Uj6FijC31MJCaz3pxjz3iN6XQl0fGQjQGc9cQFEyOjYmvRkRVpA49G+ulo3qzMIk5
	 phr+DjppcUy8w==
Date: Wed, 30 Dec 2026 03:55:04 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ding Feng <dingf3ng@gmail.com>, Sasha Levin <sashal@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: don't stop at a shortcut when looking for
 nested keyrings
Message-ID: <azRkeOHWAMXQqtWg@kernel.org>
References: <20261214034052.28465-1-dingf3ng@gmail.com>
 <ayrbb0HcE3ti8lLn@kernel.org>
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
In-Reply-To: <ayrbb0HcE3ti8lLn@kernel.org>

On Tue, Dec 22, 2026 at 10:19:59PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 14, 2026 at 11:40:52AM +0800, Ding Feng wrote:
> > search_nested_keyrings() scans the slots of a keyring's root node for
> > nested keyrings. When a slot holds a shortcut, it descends into it. On the
> > way back up to the root it assumes that it came from slot 0 and that
> > nothing is left to scan, so it ignores the slots after the shortcut. Nested
> > keyrings in those slots are missed, and so are their keys.
> > 
> > About 17 links to keys with similar index hashes are enough to create such
> > a shortcut. KEYCTL_SEARCH then does not find the keys in a missed keyring,
> > and operations that need possession of them can fail with EACCES.
> > 
> > Keyrings are either in the root node itself or below its slot 0, which is
> > followed before the scan starts. Skip any other shortcut or node that the
> > root points to.
> > 
> > Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> > ---
> > v2: Reworded the commit message and dropped its last two paragraphs, as Jarkko
> > asked. No change to the code.
> > v1: https://lore.kernel.org/all/20261213005534.9426-1-dingf3ng@gmail.com/
> > 
> > This is for v7.4 and stable only. Commit 75b037b3eb6d ("KEYS: Replace
> > assoc_array with rhashtable") in linux-next removes this loop.
> > 
> > Tested on v7.4-rc6 in QEMU with 200 keyrings that each hold a nested keyring
> > and 17 such links. In three runs the search missed the key in 8, 3 and 13 of
> > the 200 keyrings without the patch, and in none with it.
> > 
> > Our verification tool and the AI coding assistant Claude helped to find this.
> > Claude was also used to write the patch, the test and this text.
> 
> I prefer not to have this because I don't understand what I should
> make of this. How this should affect on anything?
> 
> You have a brief an understandable commit message i.e., I believe
> (and hope) that you've done also your own thinking too, and that
> is what matters to me.
> 
> Not a fan of AI disclaimers so have to make this statement all
> the time. I can see when all is slop. It's not in this particular
> case.
> 
> > 
> >  security/keys/keyring.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> > 
> > diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> > index 357f563..7ed2016 100644
> > --- a/security/keys/keyring.c
> > +++ b/security/keys/keyring.c
> > @@ -785,9 +785,10 @@ ascend_to_node:
> >  		ptr = READ_ONCE(node->slots[slot]);
> >  
> >  		if (assoc_array_ptr_is_meta(ptr)) {
> > -			if (node->back_pointer ||
> > -			    assoc_array_ptr_is_shortcut(ptr))
> > +			if (node->back_pointer)
> >  				goto descend_to_node;
> > +			/* Only root slot 0 can lead to keyrings. */
> > +			continue;
> >  		}
> >  
> >  		if (!keyring_ptr_is_keyring(ptr))
> > -- 
> > 2.56.1
> >
> 
> Thank you.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> Br, Jarkko

Sasha, I don't think I've ever addressed stable-only patch (will
not go to mainline).

How should I proceed with this?

Br, Jarkko
