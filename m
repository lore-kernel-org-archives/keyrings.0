Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594578;
	b=r831rHq1fuAkqlEOiniKkH4pHRO2EdXtFYhEpRAjKWojMMiJQqNJX+vslgg6cnM0cWXB
	 MYiRuC4mb3OIsILmnNyMWnyxJKR/Jj3aDSM9KqZVpjxEm1dwWS3F6G14SYhz+LZQTVhmF
	 3xNev7uizNc9dlemNkTsNSiGzdvOloAHgDQTTyYyqzvOvfalw3kilKQ0VmfkaLKTFlE5L
	 Qa3CALd+NklThSPPW0dB2rLx2qUOJpK3yqX3DEb+vNSQ7tfGSV6ikaXvFTd6uD2HmPggB
	 m0gMc6Gkj3MT0S89Djz04DXvxnjukpWAlrPqMY7Bsa4BYiL/zCV3loE/RR2N2IbYoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tjIqmw1u/KtiTBb5hWHIC6Z4kcwWTU8+8AKFx12k164=;
	b=HpPNQGuwNwHwryg7fuZwEYzaVzZg/rUVaSt1KMh6M+D3CUMx/np6Yw1mGnymBio5pA1Y
	 gGvcBs3t4gV02vaIG2DCIwBSSZ8l7HpPiIkJdOk8Ax0ebUmixAZ5GT3cq/rjSxCOgLJMw
	 WQmD9ofIRRhhWGcAq+788s+QnfKI1ZkvOGvAPXEzo8KBVb8I1K+4U90rXFt6uoA7f6sRu
	 mUWaqgDYbQlusu3w06RCtM/YU+a5PUpKxuCzdsx2zZPTa5t3Xdjb7A5mRyjLyZBTfuK+f
	 Z7musVnVOXUIXC7+VHV71EOryzhIhKEhKHclE+R/o/Pm9MXXBQ0/CKskGglydVSJL6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrV1ekJM;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE6C606A682
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 11:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE6C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JrV1ekJM
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b35e6f613dso3635977b3.1
        for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 03:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594576; x=1798199376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tjIqmw1u/KtiTBb5hWHIC6Z4kcwWTU8+8AKFx12k164=;
        b=JrV1ekJMHaX/zJTZmna7PRqSWlUfF7+EdiAvOyAMnHHl54TNt+jD4nrJF1qOR5YXtF
         UetdB2nyIsCX+YdgKFgzcrrMscKLiSVaf1LeoXaQqvDz+Pp23rLLZFDeGWlh61TO8vvL
         zM1+iXDJR+/FkmkhGzUC31dKeJhC3bu780+PTPhODE/JHmtnxg039cBX19M7eW0Sk6Pr
         NiTu2Y9Jgt9NR25saZwWLnwpL3ZydXjScFVokF/BWP1Ob0qqQFvuk2z8TwqrH5SSEet0
         3d0YpBLQy4aDHO25M0jHGyid3Ih6aOe/mJsRcFQCafrPunVSS8nNyWYnQo9qN7CPNIvJ
         avRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594576; x=1798199376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjIqmw1u/KtiTBb5hWHIC6Z4kcwWTU8+8AKFx12k164=;
        b=tkbLxhImdBUF1PNPitWQ8OBzoctJrN/QpGU5xmSShEebzgY7HY6x4SaXZgq/3F3z7z
         24QmkvHMU4xyMG+Ik/awlRlc6L+J/bnAlwJd77SiuW9wYvC9pkyIbiHPxf6CFhFhM1Rw
         lGqAD4zMORh+XdXhhqQUASlbwhCpkTa4Z8v1CKIW6SkFNZi/WwTzwsnIA7QfkIyzX1nh
         7dQRV+2t1Zoqvng5yAR3G0OhLFlVP/27nom4gizh9poZPttSTh494qmk1thVfjUoJtxl
         M3i6GREzmkIyv+xVUdOy0U6gy/Q6mb/cmHjgwwd2VAT2Ck0zIvYe+BkfOhja3ZWNhQWL
         siGQ==
X-Forwarded-Encrypted: i=1; AL+hErHtURaDPOoi4OAsDjRxMtgkaL69AUVRmuWEMfTILgI/lsWzqZz2gaq4b0Ta3+Y/e5RZpGp6V5XJkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPeWktE5Tj81Hy4LcdCCG9Iyvc9snQxnzcdple2VW7OA+2/N5S
	4sXGSdPegsjUrMqs58NvuIJXHFPeeUtxfBegN72JCt1f2QJr/c9n+yWc
X-Gm-Gg: AZFdTZf01irrGxzQrzUzcTMz/eXKypqe2CLrHtEEULs+zfg/GndrQpESexPNB9+HgPV
	244+l/JA2Rt+P2AGdSy37wmrebQWxea/3OIRkfSi6dVoUodcBoAs7/y5n1aZaDP6wd8tYggHWom
	DnbYD5IulIkupP3orpQC2a1b6oz+byUvuZg/FRpRN/j+Z0h+hjmvjTIZ/xCCKbrgAV/Q05ZujOP
	1cqArswX6iyETSarvqBAa0nbRlFHw3luO4MWUAVRfXhYrkxem4MuJMrSnx8P10NGUNgMj+V7HLm
	8xc22bGNhbYG8sEcakk9DsomvIbfJYGgKSF6XSWq1aFjSR97fAnh9xLmzjandi+0WLUq/wYh/DA
	HIUor7u60KG6F19aBP8tXWM9RFmTe4W3s4QX12HP556dIegUhuDaQArYogbZuwryHe2YYZTT0xd
	xjmZaX7PfhqoXJon4hrW9M/1uc5U1vcYNx+jzHxUaXY9H8Z5Pm2fgS701spZtxFaMB9Ttnuqh2a
	52ZU6ZlQI3PpVKZnOo0Ystf50efojrV1KJD7I3/Y0qeDze/tQs0/6uBtqI08O4hgCiuMy2qz7l/
	NS/xJ7NSVr0uK6WwdqD2aM1H3+rWsTtJqYqYbFQU1eF3crmxfNWRe/r47A==
X-Received: by 2002:a05:690c:a845:10b0:8b7:f07b:784e with SMTP id 00721157ae682-8b7f07b78e6mr7933487b3.42.1797594575620;
        Fri, 18 Dec 2026 03:49:35 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462fe3sm52356017b3.28.2026.12.18.03.49.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:49:34 -0800 (PST)
Message-ID: <2d4c2df3-3502-4fd5-825a-5c4ab9b3f90f@gmail.com>
Date: Fri, 18 Dec 2026 06:49:33 -0500
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 11/11] nvme-auth: distinguish between generated and
 pre-provisioned keys
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-11-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-11-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> To handle pre-provisioned keys add a flag 'generated' to distinguish
> whether the keys have been auto-generated (which should be invalidated
> after use) or pre-provisioned (which should not be invalidated).
> Pre-provisioned keys can only be changed by updating the key contents
> (ie calling 'keyctl update') independent on the nvme connections;
> once that is done a re-authentication can be triggered by writing the
> key serial of the key into 'kxchap_host_key' or 'kxchap_ctrl_key';
> this will pick up the modified keys and start re-authentication.
> Generated and pre-provisioned keys are mutually exclusive for the host
> side. If a connection starts with pre-provisioned keys any updates via
> the 'dhchap_secret' and 'dhchap_ctrl_secret' sysfs attributes are
> disallowed, and writes to 'kxchap_host_key' and 'kxchap_ctrl_key' sysfs
> attributes are allowed. If a connection starts with generated keys any
> writes to the 'dhchap_secret' and 'dhchap_ctrl' sysfs attributes are
> allowed, and writes to the 'kxchap_host_key' and 'kxchap_ctrl_key' sysfs
> attributes are disallowed.
> For the target side one can change between pre-provisioned and generated
> keys, but be aware that generated keys are invalidated once a new key has
> been generated. That doesn't affect any currently running authentication,
> but any authentication starting after the change will be using the new
> keys.
> 
> Suggested-by: Martin Belanger <martin.nvme.dev@gmail.com>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  Documentation/ABI/stable/sysfs-nvme  |  21 +++--
>  drivers/nvme/common/keytype-dhchap.c |  33 ++++++++
>  drivers/nvme/host/auth.c             |  22 ++++++
>  drivers/nvme/host/fabrics.c          |  92 ++++++++++++++++++++--
>  drivers/nvme/host/fabrics.h          |   6 ++
>  drivers/nvme/host/nvme.h             |   2 +
>  drivers/nvme/host/sysfs.c            | 144 +++++++++++++++++++++++++++++++----
>  drivers/nvme/target/auth.c           |  47 +++++++++---
>  drivers/nvme/target/configfs.c       |  28 ++++---
>  drivers/nvme/target/nvmet.h          |   2 +
>  include/linux/nvme-keyring.h         |   5 ++
>  11 files changed, 356 insertions(+), 46 deletions(-)
> 
> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
> index eb1cf2acf72f92ec65ada40ecea0fad0bc8b76a5..19a82866ce4a96b1fbd7a672de41933beb31ae86 100644
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -174,8 +174,12 @@ Description:
>  		dhchap_secret: Shows or sets the host DH-HMAC-CHAP secret
>  		for this controller. Reading returns "none" if not set
>  		or an error if the key holding the secret is invalid.
> +		For pre-populated keys (ie keys which are specified via
> +		kxchap_host_key) reading returns the key serial in
> +		hexadecimal.
>  		Writing must use the "DHHC-1:" key format and triggers
> -		re-authentication.
> +		re-authentication, and returns an error for pre-populated
> +		keys.
>  
>  		dhchap_ctrl_secret: Shows or sets the controller
>  		DH-HMAC-CHAP secret for bidirectional authentication.
> @@ -192,13 +196,18 @@ Contact:	Hannes Reinecke <hare@suse.de>
>  Description:
>  		kxchap_host_key: Shows the key serial (in hexadecimal format)
>  		of the key containing the DH-HMAC-CHAP secret for this controller.
> -		Reading returns an empty string if not set or an error code
> -		if the key is invalid.
> +		Reading returns an empty string if not set or an error
> +		if the key is invalid. Writing the key serial of
> +		a pre-provisioned key triggers re-authentication with
> +		the current key contents; this allows to rotate a
> +		pre-provisioned key by updating the key contents.
> +		Writing any other value (including the key serial of keys
> +		set via dhchap_secret) returns an error.
>  
>  		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
> -		of the key containing
> -		the DH-HMAC-CHAP controller secret for bidirectional authentication.
> -		Same format as dhchap_key.
> +		of the key containing the DH-HMAC-CHAP controller secret for
> +		bidirectional authentication.
> +		Same format as kxchap_host_key.
>  
>  		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>  		for fabrics controllers.
> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
> index 04162c913d34119764e9d8baa7b84e6272b02de5..1df9bc5d07376215feb00e44eaa9f92825dfb163 100644
> --- a/drivers/nvme/common/keytype-dhchap.c
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -293,6 +293,39 @@ struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
>  }
>  EXPORT_SYMBOL_GPL(nvme_dhchap_psk_create);
>  
> +/**
> + * nvme_dhchap_lookup_key - lookup a pre-provisioned DH-HMAC-CHAP key
> + * @key_id: key serial of the key
> + *
> + * Looks up the key with serial @key_id and checks whether it is
> + * a valid DH-HMAC-CHAP key.
> + *
> + * Returns the key with a reference held or an error pointer on failure.
> + */
> +struct key *nvme_dhchap_lookup_key(key_serial_t key_id)
> +{
> +	key_ref_t keyref;
> +	struct key *key;
> +	int ret;
> +
> +	keyref = lookup_user_key(key_id, 0, KEY_NEED_SEARCH);
> +	if (IS_ERR(keyref)) {
> +		pr_debug("dhchap key %08x not found\n", key_id);
> +		return ERR_CAST(keyref);
> +	}
> +	key = key_ref_to_ptr(keyref);
> +	down_read(&key->sem);
> +	ret = nvme_dhchap_validate_key(key);
> +	up_read(&key->sem);
> +	if (ret) {
> +		pr_debug("dhchap key %08x invalid\n", key_id);
> +		key_put(key);
> +		return ERR_PTR(ret);
> +	}
> +	return key;
> +}
> +EXPORT_SYMBOL_GPL(nvme_dhchap_lookup_key);
> +
>  /**
>   * nvme_dhchap_psk_hash - return the hmac number
>   * @key: key to use
> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index ba1408d951a13a38d5262009de7864c2d36c426e..9dda5efd8a31dcd1c54381f90b7216b8bc13da33 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -1027,15 +1027,32 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
>  static void nvme_auth_clear_key(struct nvme_ctrl *ctrl, bool is_ctrl)
>  {
>  	struct key *key;
> +	key_serial_t key_id;
> +	bool generated;
>  
> +	if (!ctrl->opts)
> +		return;
>  	if (is_ctrl) {
> +		key_id = key_serial(ctrl->opts->dhchap_ctrl_key);
>  		key = ctrl->ctrl_key;
>  		ctrl->ctrl_key = NULL;
> +		generated = ctrl->ctrl_key_generated;
> +		ctrl->ctrl_key_generated = false;
>  	} else {
> +		key_id = key_serial(ctrl->opts->dhchap_key);
>  		key = ctrl->host_key;
>  		ctrl->host_key = NULL;
> +		generated = ctrl->host_key_generated;
> +		ctrl->host_key_generated = false;
>  	}
>  	if (key) {
> +		if (generated && key_serial(key) != key_id) {
> +			dev_dbg(ctrl->device,
> +				"%s: invalidate dhchap%s key %08x\n",
> +				__func__, is_ctrl ? " ctrl" : " host",
> +				key_serial(key));
> +			key_invalidate(key);
> +		}
>  		dev_dbg(ctrl->device, "%s: drop dhchap%s key %08x\n",
>  			__func__, is_ctrl ? " ctrl" : " host",
>  			key_serial(key));
> @@ -1050,6 +1067,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  {
>  	struct nvme_dhchap_queue_context *chap;
>  	struct key *host_key, *ctrl_key = NULL;
> +	bool host_key_generated, ctrl_key_generated = false;
>  	int i, ret;
>  
>  	mutex_init(&ctrl->dhchap_auth_mutex);
> @@ -1072,6 +1090,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  			key_serial(ctrl->opts->dhchap_key));
>  		return ret;
>  	}
> +	host_key_generated = ctrl->opts->dhchap_key_generated;
>  
>  	if (ctrl->opts->dhchap_ctrl_key) {
>  		ctrl_key = key_get(ctrl->opts->dhchap_ctrl_key);
> @@ -1085,6 +1104,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  				key_serial(ctrl->opts->dhchap_ctrl_key));
>  			return ret;
>  		}
> +		ctrl_key_generated = ctrl->opts->dhchap_ctrl_key_generated;
>  	}
>  
>  	pr_debug("%s: using dhchap host key %08x\n",
> @@ -1092,6 +1112,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  	if (ctrl->host_key)
>  		nvme_auth_clear_host_key(ctrl);
>  	ctrl->host_key = host_key;
> +	ctrl->host_key_generated = host_key_generated;
>  
>  	if (ctrl->ctrl_key)
>  		nvme_auth_clear_ctrl_key(ctrl);
> @@ -1099,6 +1120,7 @@ int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>  		pr_debug("%s: using dhchap ctrl key %08x\n",
>  			 __func__, key_serial(ctrl_key));
>  		ctrl->ctrl_key = ctrl_key;
> +		ctrl->ctrl_key_generated = ctrl_key_generated;
>  	}
>  
>  	ctrl->dhchap_ctxs = kvzalloc_objs(*chap, ctrl_max_dhchaps(ctrl));
> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
> index e14c6b828fac316dc7342a3738a961ae3aa1b725..3b06b38f58c0988a91baad7a422ae28b6456abd0 100644
> --- a/drivers/nvme/host/fabrics.c
> +++ b/drivers/nvme/host/fabrics.c
> @@ -741,6 +741,8 @@ static const match_table_t opt_tokens = {
>  #ifdef CONFIG_NVME_HOST_AUTH
>  	{ NVMF_OPT_DHCHAP_SECRET,	"dhchap_secret=%s"	},
>  	{ NVMF_OPT_DHCHAP_CTRL_SECRET,	"dhchap_ctrl_secret=%s"	},
> +	{ NVMF_OPT_KXCHAP_HOST_KEY,	"kxchap_host_key=%d"	},
> +	{ NVMF_OPT_KXCHAP_CTRL_KEY,	"kxchap_ctrl_key=%d"	},
>  #endif
>  #ifdef CONFIG_NVME_TCP_TLS
>  	{ NVMF_OPT_TLS,			"tls"			},
> @@ -755,6 +757,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>  	substring_t args[MAX_OPT_ARGS];
>  	char *options, *o, *p;
>  	char *host_secret = NULL, *ctrl_secret = NULL;
> +	key_serial_t kxchap_host_key_id = 0, kxchap_ctrl_key_id = 0;
>  	int token, ret = 0;
>  	size_t nqnlen  = 0;
>  	int ctrl_loss_tmo = NVMF_DEF_CTRL_LOSS_TMO, key_id;
> @@ -777,7 +780,9 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>  	opts->keyring = NULL;
>  	opts->concat = false;
>  	opts->dhchap_key = NULL;
> +	opts->dhchap_key_generated = false;
>  	opts->dhchap_ctrl_key = NULL;
> +	opts->dhchap_ctrl_key_generated = false;
>  
>  	options = o = kstrdup(buf, GFP_KERNEL);
>  	if (!options)
> @@ -1072,6 +1077,20 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>  			kfree_sensitive(ctrl_secret);
>  			ctrl_secret = p;
>  			break;
> +		case NVMF_OPT_KXCHAP_HOST_KEY:
> +			if (match_int(args, &kxchap_host_key_id) ||
> +			    kxchap_host_key_id <= 0) {
> +				ret = -EINVAL;
> +				goto out;
> +			}
> +			break;
> +		case NVMF_OPT_KXCHAP_CTRL_KEY:
> +			if (match_int(args, &kxchap_ctrl_key_id) ||
> +			    kxchap_ctrl_key_id <= 0) {
> +				ret = -EINVAL;
> +				goto out;
> +			}
> +			break;
>  		case NVMF_OPT_TLS:
>  			if (!IS_ENABLED(CONFIG_NVME_TCP_TLS)) {
>  				pr_err("TLS is not supported\n");
> @@ -1122,19 +1141,58 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>  		goto out;
>  	}
>  
> -	if (host_secret) {
> +	if (kxchap_host_key_id > 0) {
> +		if (host_secret) {
> +			pr_warn("cannot specify both 'dhchap_secret' and 'kxchap_host_key'\n");
> +			ret = -EINVAL;
> +			goto out;
> +		}
>  #ifdef CONFIG_NVME_HOST_AUTH
> +		key = nvme_dhchap_lookup_key(kxchap_host_key_id);
> +		if (IS_ERR(key)) {
> +			pr_err("invalid dhchap host key %08x\n",
> +			       kxchap_host_key_id);
> +			ret = PTR_ERR(key);
> +			goto out;
> +		}
> +		pr_debug("using pre-populated host key %08x\n",
> +			 key_serial(key));
> +		opts->dhchap_key = key;
> +		opts->dhchap_key_generated = false;
> +	} else if (host_secret) {
>  		key = nvme_dhchap_psk_create(host_secret, strlen(host_secret));
>  		if (IS_ERR(key)) {
>  			ret = PTR_ERR(key);
>  			goto out;
>  		}
> -		pr_debug("using dhchap host key %08x\n", key_serial(key));
> +		pr_debug("using generated host key %08x\n", key_serial(key));
>  		opts->dhchap_key = key;
> +		opts->dhchap_key_generated = true;
>  #endif
>  	}
> -	if (ctrl_secret) {
> +	if (kxchap_ctrl_key_id > 0) {
> +		if (!opts->dhchap_key) {
> +			ret = -EINVAL;
> +			goto out;
> +		}
> +		if (ctrl_secret) {
> +			pr_warn("cannot specify both 'dhchap_ctrl_secret' and 'kxchap_ctrl_key'\n");
> +			ret = -EINVAL;
> +			goto out;
> +		}
>  #ifdef CONFIG_NVME_HOST_AUTH
> +		key = nvme_dhchap_lookup_key(kxchap_ctrl_key_id);
> +		if (IS_ERR(key)) {
> +			pr_err("invalid dhchap ctrl key %08x\n",
> +			       kxchap_ctrl_key_id);
> +			ret = PTR_ERR(key);
> +			goto out;
> +		}
> +		pr_debug("using pre-populated ctrl key %08x\n",
> +			 key_serial(key));
> +		opts->dhchap_ctrl_key = key;
> +		opts->dhchap_ctrl_key_generated = false;
> +	} else if (ctrl_secret) {
>  		if (!opts->dhchap_key) {
>  			ret = -EINVAL;
>  			goto out;
> @@ -1144,8 +1202,9 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>  			ret = PTR_ERR(key);
>  			goto out;
>  		}
> -		pr_debug("using dhchap ctrl key %08x\n", key_serial(key));
> +		pr_debug("using generated ctrl key %08x\n", key_serial(key));
>  		opts->dhchap_ctrl_key = key;
> +		opts->dhchap_ctrl_key_generated = true;
>  #endif
>  	}
>  
> @@ -1353,9 +1412,27 @@ static int nvmf_check_allowed_opts(struct nvmf_ctrl_options *opts,
>  
>  void nvmf_free_options(struct nvmf_ctrl_options *opts)
>  {
> +	struct key *key;
> +
>  	nvmf_host_put(opts->host);
> -	key_put(opts->dhchap_key);
> -	key_put(opts->dhchap_ctrl_key);
> +	if (opts->dhchap_key) {
> +		key = opts->dhchap_key;
> +		if (opts->dhchap_key_generated) {
> +			pr_debug("invalidate dhchap host key %08x\n",
> +				 key_serial(key));
> +			key_invalidate(key);
> +		}
> +		key_put(key);
> +	}
> +	if (opts->dhchap_ctrl_key) {
> +		key = opts->dhchap_ctrl_key;
> +		if (opts->dhchap_ctrl_key_generated) {
> +			pr_debug("invalidate dhchap ctrl key %08x\n",
> +				 key_serial(key));
> +			key_invalidate(key);
> +		}
> +		key_put(key);
> +	}
>  	key_put(opts->keyring);
>  	key_put(opts->tls_key);
>  	kfree(opts->transport);
> @@ -1374,7 +1451,8 @@ EXPORT_SYMBOL_GPL(nvmf_free_options);
>  				 NVMF_OPT_HOST_ID | NVMF_OPT_DUP_CONNECT |\
>  				 NVMF_OPT_DISABLE_SQFLOW | NVMF_OPT_DISCOVERY |\
>  				 NVMF_OPT_FAIL_FAST_TMO | NVMF_OPT_DHCHAP_SECRET |\
> -				 NVMF_OPT_DHCHAP_CTRL_SECRET)
> +				 NVMF_OPT_DHCHAP_CTRL_SECRET |\
> +				 NVMF_OPT_KXCHAP_HOST_KEY | NVMF_OPT_KXCHAP_CTRL_KEY)
>  
>  static struct nvme_ctrl *
>  nvmf_create_ctrl(struct device *dev, const char *buf)
> diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
> index 786f1b4819f076ac1f133070523be1780ec4d8b7..e3bd4176136480387ac59f215aa925bf52af16f7 100644
> --- a/drivers/nvme/host/fabrics.h
> +++ b/drivers/nvme/host/fabrics.h
> @@ -67,6 +67,8 @@ enum {
>  	NVMF_OPT_KEYRING	= 1 << 26,
>  	NVMF_OPT_TLS_KEY	= 1 << 27,
>  	NVMF_OPT_CONCAT		= 1 << 28,
> +	NVMF_OPT_KXCHAP_HOST_KEY = 1 << 29,
> +	NVMF_OPT_KXCHAP_CTRL_KEY = 1 << 30,
>  };
>  
>  /**
> @@ -99,6 +101,8 @@ enum {
>   * @dhchap_key: DH-HMAC-CHAP pre-shared key
>   * @dhchap_ctrl_key: DH-HMAC-CHAP controller pre-shared key for bi-directional
>   *              authentication
> + * @dhchap_key_generated: True if the @dhchap_key has been auto-generated
> + * @dhchap_ctrl_key_generated: True if @dhchap_ctrl_key has been auto-generated
>   * @keyring:    Keyring to use for key lookups
>   * @tls_key:    TLS key for encrypted connections (TCP)
>   * @tls:        Start TLS encrypted connections (TCP)
> @@ -129,6 +133,8 @@ struct nvmf_ctrl_options {
>  	struct nvmf_host	*host;
>  	struct key		*dhchap_key;
>  	struct key		*dhchap_ctrl_key;
> +	bool			dhchap_key_generated;
> +	bool			dhchap_ctrl_key_generated;
>  	struct key		*keyring;
>  	struct key		*tls_key;
>  	bool			tls;
> diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> index 434e3612c996a969075aa5844c51906c605e6f56..1161f94cca19b1e223ebc4e2894c6e3ae7d6779a 100644
> --- a/drivers/nvme/host/nvme.h
> +++ b/drivers/nvme/host/nvme.h
> @@ -464,6 +464,8 @@ struct nvme_ctrl {
>  	struct key *host_key;
>  	struct key *ctrl_key;
>  	u16 transaction;
> +	bool host_key_generated;
> +	bool ctrl_key_generated;
>  #endif
>  	key_serial_t tls_pskid;
>  
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index dcc7b657af4e6efda917b18d9eccd0149860da69..eb279bd83247c372d8d20adc5fbdf76abf020261 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -833,11 +833,15 @@ static ssize_t dhchap_secret_show(struct device *dev,
>  	down_read(&key->sem);
>  	ret = nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		count = key->type->read(key, buf, PAGE_SIZE);
> -		if (count > 0) {
> -			buf[count] = '\n';
> -			count++;
> -		}
> +		if (ctrl->host_key_generated) {
> +			count = key->type->read(key, buf, PAGE_SIZE);
> +			if (count > 0) {
> +				buf[count] = '\n';
> +				count++;
> +			}
> +		} else
> +			count = sysfs_emit(buf, "0x%08x\n",
> +					   key_serial(key));
>  	}
>  	up_read(&key->sem);
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);
> @@ -855,7 +859,12 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  
>  	if (!ctrl->opts->dhchap_key || !count)
>  		return -EINVAL;
> -
> +	/* Pre-populated keys have to be changed via 'kxchap_host_key' */
> +	if (!ctrl->opts->dhchap_key_generated) {
> +		dev_warn(ctrl->device,
> +			 "cannot change pre-populated host key\n");
> +		return -EPERM;
> +	}
>  	len = strcspn(buf, "\n");
>  	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
>  	if (!dhchap_secret)
> @@ -878,6 +887,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  		}
>  	}
>  	ctrl->host_key = key;
> +	ctrl->host_key_generated = true;
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);
>  	kfree_sensitive(dhchap_secret);
>  	/* Start re-authentication */
> @@ -911,11 +921,14 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
>  	down_read(&key->sem);
>  	ret = nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		count = key->type->read(key, buf, PAGE_SIZE);
> -		if (count > 0) {
> -			buf[count] = '\n';
> -			count++;
> -		}
> +		if (ctrl->ctrl_key_generated) {
> +			count = key->type->read(key, buf, PAGE_SIZE);
> +			if (count > 0) {
> +				buf[count] = '\n';
> +				count++;
> +			}
> +		} else
> +			count = sysfs_emit(buf, "0x%08x\n", key_serial(key));
>  	}
>  	up_read(&key->sem);
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);
> @@ -933,6 +946,12 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  
>  	if (!ctrl->opts->dhchap_ctrl_key || !count)
>  		return -EINVAL;
> +	/* Pre-populated keys have to be changed via 'kxchap_ctrl_key' */
> +	if (!ctrl->opts->dhchap_ctrl_key_generated) {
> +		dev_warn(ctrl->device,
> +			 "cannot change pre-populated ctrl key\n");
> +		return -EPERM;
> +	}
>  
>  	len = strcspn(buf, "\n");
>  	dhchap_secret = kzalloc(len + 1, GFP_KERNEL);
> @@ -956,6 +975,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  		}
>  	}
>  	ctrl->ctrl_key = key;
> +	ctrl->ctrl_key_generated = true;
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);
>  	kfree_sensitive(dhchap_secret);
>  	/* Start re-authentication */
> @@ -994,7 +1014,56 @@ static ssize_t kxchap_host_key_show(struct device *dev,
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);
>  	return ret < 0 ? ret : count;
>  }
> -static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
> +
> +static ssize_t kxchap_host_key_store(struct device *dev,
> +		struct device_attribute *attr, const char *buf, size_t count)
> +{
> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
> +	struct key *old_key;
> +	key_serial_t key_id;
> +	int ret;
> +
> +	if (!ctrl->opts->dhchap_key || !count)
> +		return -EINVAL;
> +
> +	/* Generated keys have to be changed via 'dhchap_secret' */
> +	if (ctrl->opts->dhchap_key_generated) {
> +		dev_warn(ctrl->device,
> +			 "cannot change generated host key\n");
> +		return -EPERM;
> +	}
> +	ret = kstrtos32(buf, 0, &key_id);
> +	if (ret)
> +		return ret;
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	old_key = ctrl->host_key;
> +	if (!old_key) {
> +		ret = -ENOKEY;
> +		goto out_unlock;
> +	}
> +	down_read(&old_key->sem);
> +	if (key_serial(old_key) != key_id) {
> +		dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
> +			 key_id);
> +		ret = -EBUSY;
> +	} else {
> +		ret = nvme_dhchap_validate_key(old_key);
> +		if (ret)
> +			dev_warn(ctrl->device, "host key %08x invalid\n",
> +				 key_serial(old_key));
> +	}
> +	up_read(&old_key->sem);
> +out_unlock:
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	if (!ret) {
> +		/* Start re-authentication */
> +		dev_info(ctrl->device, "re-authenticating controller\n");
> +		queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +		flush_work(&ctrl->dhchap_auth_work);
> +	}
> +	return ret ? ret : count;
> +}
> +static DEVICE_ATTR_ADMIN_RW(kxchap_host_key);
>  
>  static ssize_t kxchap_ctrl_key_show(struct device *dev,
>  		struct device_attribute *attr, char *buf)
> @@ -1018,7 +1087,56 @@ static ssize_t kxchap_ctrl_key_show(struct device *dev,
>  	mutex_unlock(&ctrl->dhchap_auth_mutex);
>  	return ret < 0 ? ret : count;
>  }
> -static DEVICE_ATTR_ADMIN_RO(kxchap_ctrl_key);
> +
> +static ssize_t kxchap_ctrl_key_store(struct device *dev,
> +		struct device_attribute *attr, const char *buf, size_t count)
> +{
> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
> +	struct key *old_key;
> +	key_serial_t key_id;
> +	int ret;
> +
> +	if (!ctrl->opts->dhchap_ctrl_key || !count)
> +		return -EINVAL;
> +	/* Generated keys have to be changed via 'dhchap_ctrl_secret' */
> +	if (ctrl->opts->dhchap_ctrl_key_generated) {
> +		dev_warn(ctrl->device,
> +			 "cannot change generated ctrl key\n");
> +		return -EPERM;
> +	}
> +
> +	ret = kstrtos32(buf, 0, &key_id);
> +	if (ret)
> +		return ret;
> +	mutex_lock(&ctrl->dhchap_auth_mutex);
> +	old_key = ctrl->ctrl_key;
> +	if (!old_key) {
> +		ret = -ENOKEY;
> +		goto out_unlock;
> +	}
> +	down_read(&old_key->sem);
> +	if (key_serial(old_key) != key_id) {
> +		dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
> +			 key_id);
> +		ret = -EBUSY;
> +	} else {
> +		ret = nvme_dhchap_validate_key(old_key);
> +		if (ret)
> +			dev_warn(ctrl->device, "ctrl key %08x invalid\n",
> +				 key_serial(old_key));
> +	}
> +	up_read(&old_key->sem);
> +out_unlock:
> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> +	if (!ret) {
> +		/* Start re-authentication */
> +		dev_info(ctrl->device, "re-authenticating controller\n");
> +		queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +		flush_work(&ctrl->dhchap_auth_work);
> +	}
> +	return ret ? ret : count;
> +}
> +static DEVICE_ATTR_ADMIN_RW(kxchap_ctrl_key);
>  #endif
>  
>  static struct attribute *nvme_dev_attrs[] = {
> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index 6339ac3731cede2acd6efd13787cddce5f301e08..64f65b951cc18ca82dd0edebeaeac109c09afae8 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -20,59 +20,82 @@
>  #include "nvmet.h"
>  
>  static void nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
> -				 struct key *new_key)
> +				  struct key *new_key, bool new_generated)
>  {
>  	struct key *old_key = NULL;
> +	bool old_generated = false;
>  
>  	if (set_ctrl) {
>  		if (host->dhchap_ctrl_key) {
>  			old_key = host->dhchap_ctrl_key;
> +			old_generated = host->dhchap_ctrl_key_generated;
>  			if (key_serial(old_key) == key_serial(new_key))
>  				return;
>  		}
>  		host->dhchap_ctrl_key = key_get(new_key);
> +		host->dhchap_ctrl_key_generated = new_generated;
>  	} else {
>  		if (host->dhchap_key) {
>  			old_key = host->dhchap_key;
> +			old_generated = host->dhchap_key_generated;
>  			if (key_serial(old_key) == key_serial(new_key))
>  				return;
>  		}
>  		host->dhchap_key = key_get(new_key);
> +		host->dhchap_key_generated = new_generated;
>  	}
>  	if (old_key) {
> -		pr_debug("%s: invalidated %s key %08x\n", __func__,
> -			 set_ctrl ? "ctrl" : "host", key_serial(old_key));
> -		key_invalidate(old_key);
> +		/*
> +		 * Generated keys are private to this host and can be
> +		 * invalidated; pre-provisioned keys must not be modified,
> +		 * we just drop our reference.
> +		 */
> +		if (old_generated) {
> +			pr_debug("%s: invalidate %s key %08x\n", __func__,
> +				 set_ctrl ? "ctrl" : "host",
> +				 key_serial(old_key));
> +			key_invalidate(old_key);
> +		}
>  		key_put(old_key);
>  	}
>  }
>  
>  void nvmet_auth_clear_key(struct nvmet_host *host)
>  {
> -	nvmet_auth_update_key(host, false, NULL);
> -	nvmet_auth_update_key(host, true, NULL);
> +	nvmet_auth_update_key(host, false, NULL, false);
> +	nvmet_auth_update_key(host, true, NULL, false);
>  }
>  
>  int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
>  		       bool set_ctrl)
>  {
> +	key_serial_t key_id;
> +	bool generated;
>  	struct key *key;
>  	size_t len;
>  
>  	if (!secret || !strlen(secret)) {
>  		down_write(&nvmet_config_sem);
> -		nvmet_auth_update_key(host, set_ctrl, NULL);
> +		nvmet_auth_update_key(host, set_ctrl, NULL,
> +				      false);
>  		up_write(&nvmet_config_sem);
>  		return 0;
>  	}
> -	len = strcspn(secret, "\n");
> -	key = nvme_dhchap_psk_create(secret, len);
> +	if (!kstrtos32(secret, 0, &key_id) && key_id > 0) {
> +		/* Pre-provisioned key */
> +		key = nvme_dhchap_lookup_key(key_id);
> +		generated = false;
> +	} else {
> +		len = strcspn(secret, "\n");
> +		key = nvme_dhchap_psk_create(secret, len);
> +		generated = true;
> +	}
>  	if (IS_ERR(key)) {
>  		pr_debug("%s: invalid key specification\n", __func__);
>  		return PTR_ERR(key);
>  	}
>  	down_write(&nvmet_config_sem);
> -	nvmet_auth_update_key(host, set_ctrl, key);
> +	nvmet_auth_update_key(host, set_ctrl, key, generated);
>  	up_write(&nvmet_config_sem);
>  	key_put(key);
>  	return 0;
> @@ -194,6 +217,10 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
>  
>  	if (!host->dhchap_key) {
>  		pr_debug("No authentication provided\n");
> +		key_put(ctrl->host_key);
> +		ctrl->host_key = NULL;
> +		key_put(ctrl->ctrl_key);
> +		ctrl->ctrl_key = NULL;
>  		goto out_unlock;
>  	}
>  	host_key = key_get(host->dhchap_key);
> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
> index dc99478f8c0d154dbef3b28e698dccd00c5f2b70..3137d701420eafa7a8a189244be730991e7fcda7 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -2248,11 +2248,15 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
>  	down_read(&key->sem);
>  	ret = nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		ret = key->type->read(key, page, PAGE_SIZE);
> -		if (ret > 0) {
> -			page[ret] = '\n';
> -			ret++;
> -		}
> +		if (host->dhchap_key_generated) {
> +			ret = key->type->read(key, page, PAGE_SIZE);
> +			if (ret > 0) {
> +				page[ret] = '\n';
> +				ret++;
> +			}
> +		} else
> +			ret = scnprintf(page, PAGE_SIZE,
> +					"%d\n", key_serial(key));
>  	}
>  	up_read(&key->sem);
>  	key_put(key);
> @@ -2294,11 +2298,15 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
>  	down_read(&key->sem);
>  	ret = nvme_dhchap_validate_key(key);
>  	if (!ret) {
> -		ret = key->type->read(key, page, PAGE_SIZE);
> -		if (ret > 0) {
> -			page[ret] = '\n';
> -			ret++;
> -		}
> +		if (host->dhchap_ctrl_key_generated) {
> +			ret = key->type->read(key, page, PAGE_SIZE);
> +			if (ret > 0) {
> +				page[ret] = '\n';
> +				ret++;
> +			}
> +		} else
> +			ret = scnprintf(page, PAGE_SIZE,
> +					"%d\n", key_serial(key));
>  	}
>  	up_read(&key->sem);
>  	key_put(key);
> diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
> index 9ed125858cd574778c334f9c38f78c2819b4b9de..68f569a63940697e2896fa928d6f620ac1e7881a 100644
> --- a/drivers/nvme/target/nvmet.h
> +++ b/drivers/nvme/target/nvmet.h
> @@ -400,7 +400,9 @@ static inline struct nvmet_subsys *namespaces_to_subsys(
>  struct nvmet_host {
>  	struct config_group	group;
>  	struct key		*dhchap_key;
> +	bool			dhchap_key_generated;
>  	struct key		*dhchap_ctrl_key;
> +	bool			dhchap_ctrl_key_generated;
>  	u8			dhchap_hash_id;
>  	u8			dhchap_dhgroup_id;
>  };
> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index 3f6a89cf56ea14f1f281694de4888f3009ebd980..457c63614fd5f2371d01470942ea7a3d8a442a31 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h
> @@ -29,6 +29,7 @@ static inline int nvme_tls_psk_validate_key(struct key *key)
>  u8 nvme_dhchap_psk_hash(struct key *key);
>  int nvme_dhchap_validate_key(struct key *key);
>  struct key *nvme_dhchap_psk_create(const char *data, size_t data_len);
> +struct key *nvme_dhchap_lookup_key(key_serial_t key_id);
>  #else
>  static inline u8 nvme_dhchap_psk_hash(struct key *key)
>  {
> @@ -43,6 +44,10 @@ static inline struct key *nvme_dhchap_psk_create(const char *data,
>  {
>  	return ERR_PTR(-EOPNOTSUPP);
>  }
> +static inline struct key *nvme_dhchap_lookup_key(key_serial_t key_id)
> +{
> +	return ERR_PTR(-ENOKEY);
> +}
>  #endif
>  #if IS_ENABLED(CONFIG_NVME_KEYRING)
>  
> 

