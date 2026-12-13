Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184863;
	b=bK0uCd1olZxlW43jAmn7414x7ysaG5meB8pmWxs+mHcZTurAyOrSNK9+AXKJJs+H5cky
	 A9WPNGp/r8obwQUdaWHfdCNgWTZDj45XDvHlZ+wruXl6IConrah+tMZrqn/8FFvOCwvSA
	 5U94wmW+uSYTxKkRW1edJAcm+7FGEClPpiaveUz//hubJlBr7tZW9uaKzkM9Ssubfh90r
	 3OXPBQdepvTP0ZjJKwyAV0MEFPo/GUkhBE6Psb8C4Z7z/B+GFoAwtqqPdDsJZVJdyzuwl
	 igCAp2cKUMZ16VwqjGc9W2CKeGmU2KQFaYHiGgjFmY18bWdW4iNvmLBRk4f3+Y9Qfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Am3abwE3ODmYxHOUossMh66ABMA3VPSvmULv143ULaM=;
	b=0dzuk5tf7IiSq3ElBt5oNNrsxLEieDrpQnZXaj8XIqIJ7xl1JPqYfoSXT28m+b/5LuSp
	 LKjEZyogcnTrjzqkbgVotL9RzZaeXKzdfWSfFmTQ/1lCL+PeaQhMm+A8dV2nxLQA+7mJG
	 AxlMMX1FO3jYAs3jJLWURLK7u18YO+5aL3skZlOt24gca1voxezzUcB8EfuWvV6IIwrPB
	 8Wh12Ro67NqioVZZAE8Ax4zRalyqa8KzPN3Us30JFx+d0NmXaVkMsTFdL9yVe+o4Ritp3
	 2UklLzCbG9DphkfVWdYTbMao+Zn1dulZ+lPBjSYCG7pL077OqR9WwyRGIZ2n6yYReVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmaQaYeX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EF348606A31D;
	Sun, 13 Dec 2026 18:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmaQaYeX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 59DAC1F00936;
	Sun, 13 Dec 2026 18:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184862;
	bh=Am3abwE3ODmYxHOUossMh66ABMA3VPSvmULv143ULaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fmaQaYeXe1kY6/qkJcT2heiXwXqvChEYxDq/bVcywDrh/8A6v0lEuWY2329ncg1dn
	 w4ffGxkDRZ+gau+fQqHlJIGn6qV7U7ypvMlFtPQGlrrXuzAVf2Fc3pojg6YixH36SR
	 Pd1xddk3P/GB1RFzlKQFtFVkP5kB9lXNhjRSsfXCGLHASNb3r+MYB1M6O130XHfnxt
	 A8PPWgVF2IWVfVmP6xdQxPQVmqD5kq2Rn5XvNuk0CVIuJhwgSbOVJC+RzbyMprLS3U
	 al6w4tFA8/UoIlqKT5l9Tcz7CjF40SFf/Gq8GisrGjigEtDnduk1PmgA76DKu2ermz
	 nEG4gwao7/ZoQ==
Date: Sun, 13 Dec 2026 19:58:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: David Howells <dhowells@redhat.com>,
	Chen Ridong <chenridong@huawei.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] KEYS: don't stop at a shortcut when looking for nested
 keyrings
Message-ID: <ax7c2jU-j4BKeXx9@kernel.org>
References: <20261213005534.9426-1-dingf3ng@gmail.com>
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
In-Reply-To: <20261213005534.9426-1-dingf3ng@gmail.com>

On Sun, Dec 13, 2026 at 08:55:34AM +0800, Ding Feng wrote:
> search_nested_keyrings() goes through the slots of a keyring's root node to
> find the keyrings linked there. If a slot holds a shortcut, it descends. When
> it comes back up to the root, it assumes that it was below slot 0 and that
> there is nothing left to look at, so it ignores the slots after the shortcut.
> A nested keyring in one of them is missed, and so are the keys in it.
> 
> It takes about 17 links to keys whose index hashes are similar to get such a
> shortcut. From then on KEYCTL_SEARCH does not find the key in the nested
> keyring, and operations that need possession of it can fail with EACCES.
> 
> Keyrings are either in the root node itself or below its slot 0, and slot 0
> is followed before this loop starts. Anything else that the root points to
> holds no keyrings, so skip it.
> 
> The loop descends since commit 4a74da044ec9 ("security/keys: fix
> slab-out-of-bounds in key_task_permission"), because it used to mistake a
> shortcut for a key. Skipping the shortcut avoids that as well.
> 
> Found with the help of our verification tool and the AI coding assistant
> Claude. Claude was also used to write the patch, the test and this text.

Could you iterate the commit message a bit, drop the two last paragraphs
(irrelevant information) and send v2?


> 
> Fixes: 4a74da044ec9 ("security/keys: fix slab-out-of-bounds in key_task_permission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> linux-next no longer has this loop. Commit 75b037b3eb6d ("KEYS: Replace
> assoc_array with rhashtable"), which is in the pull request for v7.5,
> replaces it with a list walk that looks at every nested keyring. So this
> patch is only for v7.4 and stable, and there is no upstream commit to
> backport instead. If v7.4 is too late for it, I can send it to stable only.
> 
> Tested on v7.4-rc6 in QEMU. The test makes 200 keyrings, each with a nested
> keyring, links 17 such keys to each and then searches for the key in the
> nested one. In three runs the key was lost in 8, 3 and 13 of the 200
> keyrings without the patch, and in none with it.
> 
> With randomly named keys I did not see the problem in 24000 searches, so I
> don't expect many people to run into it. I can send the test to the
> maintainers. I have not run the keyutils test suite.

It's cool. Should be still fixed in stable kernels.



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

Br, Jarkko
