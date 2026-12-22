Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970803;
	b=X6xGBiPXWNvoqeBG+2AJglD70ktS1p5ryteKzsp5BYUErO0lJGQ9RYjcaabh1SEdcrMJ
	 E9KSII2tfKHzezAacR3Z6eNDjJg1Qgg+7Iaco/qXqsKljRxgt2lXeSsRtB0JMPD/3kdq8
	 5Whu2vCpJb/3QFTTH+9TXgsyyrCJ1Wig4+mfqOVCKbkTfpTjRWOOSJhTxTYPrl8nZB16F
	 f1peD6DR2wVb3KM3T9TjajpVmNCcaZu8PvvKZZe2RtaEH8QgDISnVBIOJF5jyKd+G5115
	 Hul6iLzSe6P9haSUxXCXDN5/+7AKUssVt2CWk+XXg45wLZn/2ZaM9YZ77C+LJm/fTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970803;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BWala3+GTwXliabPoPUY+SkfINPKLNqGUecDHnxjPic=;
	b=Qgo4PZghw8FAnAPsZIPchRPYJqqaIT6xz1x+HUrI6gmUzgf1p2x9V6jPzVjYRvwPan87
	 LXzkMmLMsKuXakloDMLjd74D2yoneuhOsaY52QRFCT1QeljB4eXJHOa2Zyy7nEZwIxUY+
	 ZhIKOcwDhDfbAblhadYjeTDfyiwvSh5j58vG61saOyoPVnEyensCOnUw2Nk6yoI8MNonH
	 yCA3bjqJ1lTL5AioGklQhYgd7picWnJJAkJdCAJD0h80jtSqWr1174KITbtq67KKMORpm
	 s2QRlBoI/Ro7fZyNQW1+yZwCyBTsuw0Avpox6qvvRguKUaXOu3y+dMugMug4tPAFW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+chlwRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CBB17606A337;
	Tue, 22 Dec 2026 20:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+chlwRU
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1E19C1F000D9;
	Tue, 22 Dec 2026 20:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970803;
	bh=BWala3+GTwXliabPoPUY+SkfINPKLNqGUecDHnxjPic=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O+chlwRUP0Fi3BN6SEPWBn3xT01JI815ph71SNYI7LOlWOwlTkSpBBYOsalZW7zB6
	 ywZsKz33F4c8niH4BAeKgx9iEDgqcxLr4soQV0ALVHedYS9Za9DojngVdAjJ092c3f
	 b8saSlTAStV+wthV3Ri17A3HhMtXBbSxdrMM5v2IfK5ihsl5HQnht4cPR6ANLapcAD
	 9AVXeNUWEHOX2TZ0QZ0SRLKFKZlkhtKWisi7DyLYKJrx1MR7oTlEin8sW2YWGDW3X8
	 gh3J2lJ7n4qHrpfgO0fr7JZ/7uWzb3xCyd+xKQLpM2WhuJPhP5o2KMsLTzlO7iUB90
	 xNa+9MZoYAIyA==
Date: Tue, 22 Dec 2026 22:19:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: don't stop at a shortcut when looking for
 nested keyrings
Message-ID: <ayrbb0HcE3ti8lLn@kernel.org>
References: <20261214034052.28465-1-dingf3ng@gmail.com>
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
In-Reply-To: <20261214034052.28465-1-dingf3ng@gmail.com>

On Mon, Dec 14, 2026 at 11:40:52AM +0800, Ding Feng wrote:
> search_nested_keyrings() scans the slots of a keyring's root node for
> nested keyrings. When a slot holds a shortcut, it descends into it. On the
> way back up to the root it assumes that it came from slot 0 and that
> nothing is left to scan, so it ignores the slots after the shortcut. Nested
> keyrings in those slots are missed, and so are their keys.
> 
> About 17 links to keys with similar index hashes are enough to create such
> a shortcut. KEYCTL_SEARCH then does not find the keys in a missed keyring,
> and operations that need possession of them can fail with EACCES.
> 
> Keyrings are either in the root node itself or below its slot 0, which is
> followed before the scan starts. Skip any other shortcut or node that the
> root points to.
> 
> Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> v2: Reworded the commit message and dropped its last two paragraphs, as Jarkko
> asked. No change to the code.
> v1: https://lore.kernel.org/all/20261213005534.9426-1-dingf3ng@gmail.com/
> 
> This is for v7.4 and stable only. Commit 75b037b3eb6d ("KEYS: Replace
> assoc_array with rhashtable") in linux-next removes this loop.
> 
> Tested on v7.4-rc6 in QEMU with 200 keyrings that each hold a nested keyring
> and 17 such links. In three runs the search missed the key in 8, 3 and 13 of
> the 200 keyrings without the patch, and in none with it.
> 
> Our verification tool and the AI coding assistant Claude helped to find this.
> Claude was also used to write the patch, the test and this text.

I prefer not to have this because I don't understand what I should
make of this. How this should affect on anything?

You have a brief an understandable commit message i.e., I believe
(and hope) that you've done also your own thinking too, and that
is what matters to me.

Not a fan of AI disclaimers so have to make this statement all
the time. I can see when all is slop. It's not in this particular
case.

> 
>  security/keys/keyring.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 357f563..7ed2016 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
> @@ -785,9 +785,10 @@ ascend_to_node:
>  		ptr = READ_ONCE(node->slots[slot]);
>  
>  		if (assoc_array_ptr_is_meta(ptr)) {
> -			if (node->back_pointer ||
> -			    assoc_array_ptr_is_shortcut(ptr))
> +			if (node->back_pointer)
>  				goto descend_to_node;
> +			/* Only root slot 0 can lead to keyrings. */
> +			continue;
>  		}
>  
>  		if (!keyring_ptr_is_keyring(ptr))
> -- 
> 2.56.1
>

Thank you.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
