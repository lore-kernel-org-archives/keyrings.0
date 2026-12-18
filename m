Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600158;
	b=twC2TatopIUsFp6Fdyp7Pun4rsnXSyyS51GM0sYHp5SCyY22TlX30gUM5Z9LOcPklQnf
	 WUuOZO/0PYD13QoRZM1zU4vsvA3XOCEMXw3vpGZKKcG4fpIQw3aMnXw/xdFy2P4YYZQIT
	 Invd/ktqqkiDLWh42aHK/G+R6UDMlg78CtOwwCzqI6VeUKV2jFdsurlY81RcQ0oiF0gZk
	 I/lXfpuhvvpHaDTwaYBo2Zm4FuxUq0ZqI2wWGpOFSKhfGxakScAQSfpgNnLTxz7XTLAwu
	 CU2nZxB+RJ2+o8Tc+9/PafQ1+d8mwFSGH79JrvWBOXslhztLmU9n9Th9rtY0etqZEhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600158;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vntPv2nV3vs6UIXZnk9pScF8HMdgPsOc6E9wB+l6vkc=;
	b=TFmvPSyhmGy0HMYP2WBqrvbBsW5Vw2f7uOYJFF3YqfQ9cmajGhAYGgm6RJeTAK7voV7L
	 FBgtOUl2IkLJDVXDR/v71+WejyMOwiiXdC1XaWwXM9zz5H75yGUfHiH0q9SE0PIN+TUdf
	 Z3d09r1FcncLuOz0MHhMHh3UgzVXGrJrlxhNXU/7hg1b3M2L3AAFBTaq8gk1fS+KQK3mD
	 oy1sS6VvHJx1mVl/WpbSFSmpk9dvmXmCRidcick1IgDWO66l9mmgKQOJUc1UUS9EJ4g4C
	 lsg5qddGIOWAQBJuY+8lagNazwT2dIGS5KoaF20REZZV4e2pIg8k23w42kEFtv6KUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0uugiYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 86389606A32D;
	Fri, 18 Dec 2026 13:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0uugiYG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9952D1F000DB;
	Fri, 18 Dec 2026 13:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600158;
	bh=vntPv2nV3vs6UIXZnk9pScF8HMdgPsOc6E9wB+l6vkc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G0uugiYGEbKzHszfjAACvWcQQZMlLdHDXeyNEI630lYHi0Qp5SVYRwi7FUjWbcjPx
	 tqYaKHLN0ICWfmR4RNNHd1kEjx/ufnYuEvW1JyOa29p+KeAUet5vUYbtSVsSw3Cs2D
	 1fKZOsFzccoHumL0PNTzo/lzMJzrakflyLTLrd2bD4nXrZSVSv1wbtQAUJLaz5zatw
	 /r7k6WVbe/QbHrBmRjdJJcdhbPL5LU/FvpB5SuDiVGwcW/2+uHhT14o3/Wo5QFMB3n
	 eFu7SZgynVAJknWq1baPc3vsQGl7kzv3N9pr16hiyNyiyJX8ZCavBbkHO0Mrk1qAfJ
	 092TRJDqWvBcQ==
Date: Fri, 18 Dec 2026 15:22:34 +0200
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
	Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH v11 05/11] nvme-auth: wait for authentication to finish
 when changing keys
Message-ID: <ayUzmm5dfy0j-XUp@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
 <20261218-dhchap-keyring-v4-v11-5-4f55c49de35a@kernel.org>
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
In-Reply-To: <20261218-dhchap-keyring-v4-v11-5-4f55c49de35a@kernel.org>

On Fri, Dec 18, 2026 at 01:58:34PM +0100, Hannes Reinecke wrote:
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
> 
> Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> Tested-by: Martin Belanger <martin.belanger@dell.com>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> ---
>  drivers/nvme/host/sysfs.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret = dhchap_secret;
>  		host_key = ctrl->host_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->host_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(host_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> @@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
>  		struct nvme_dhchap_key *key, *ctrl_key;
>  		int ret;
> @@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_ctrl_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_ctrl_secret = dhchap_secret;
>  		ctrl_key = ctrl->ctrl_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->ctrl_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(ctrl_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> 
> -- 
> 2.51.0
> 

This I could review but don't have the right focus ATM. A later round
unless this lands on this ;-)

Br, Jarkko
