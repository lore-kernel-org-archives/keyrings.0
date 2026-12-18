Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594431;
	b=qicXpxXnxiHGWjtXxiTY70lm0ZRpkX+8E/VIP67eHZAKzKYwAPiCqdljmmXOWf4gJE5a
	 TAOGbyVSVlzAwFjUUz0jwAISw9v466ANEwOLChwtObqZLl+NdMaKVC6yJX+3kLvzSaidn
	 e5M7arqP2BpOtNLOobmOjJkcE9ROpcgpXqfdFG2+buOazKm/qcZ/hJsv+5X1mBZn6p8Id
	 +yHB5I8dXAvAyUSZT0rBk8OEKe8Ng3wS/8j4tOM1InMiK1TnbReNnzrQBhPq+UY0ddSEp
	 Zw0hocIwT30vDOlFyzb/F3+zVVvdcNrepw9pGoLoG2KttBpV4B3R+QztzO8XcAgd/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=J+QqxIB0OI7gulOD6M384DYmYTBGYbxNruBBn0OR8Ig=;
	b=dZgbjz/pWNbp6xMCx6MROQlOxjA9IEbSQygXM1CDLzJr3p/nWmdhgWS2nV1tD4kj6lzK
	 VGbA7w2mZGLcgXFB7wevzsHz2h65gUU98p5mhI3Nd+5qlshG04Z/6dcvKLMcybRkK+Ej+
	 y0jjtwnc8AFID8mDSfAfeCPGSX5l2oE7HPtmw0bb0nZmwb0iAfLO4IvvV9lBy4LAbLUKE
	 oj15vq1GLGR8+Tm8nfDFHiz7fgE2lWoi7CKFumHy4t8ZAMx8cZOjCLEB1Dx6C1nHYLUDd
	 h6LEzSW47f5VGauDZeXl1UAvZ36uqZC+G2Prsyhdji3iNZSHq1uag+XyEx4ZFx7UWPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqnLir+J;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8FC606A333
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 11:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqnLir+J
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-680a88b51c0so701654d50.1
        for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 03:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594430; x=1798199230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+QqxIB0OI7gulOD6M384DYmYTBGYbxNruBBn0OR8Ig=;
        b=GqnLir+JegMNy0UKKQdL+8/JYyBra3DHwlgH+1vfkn67lw4Ji1xK6bTeJiE0h/L9VI
         FHqctPdNzv7A5C19n3CvMnA5tKMKXL6dWzpW2FkYxlHR6bGMil3C/6qjELy8hX5uI9WT
         p6MP3igiNN48GoyEjYjElGEcQNsv/D/lQLa2ChAZOF24jjlNkXAFI/b3PpuQSgJTbq+3
         MF827rKysUITCZTQXhL8+L+N/VihDwMgKgi1XG/RT0rusD0T+vQ1lImeFa3DLNBXpa18
         uX8nAeKXT/3czg6+CQt0LjQPJuEBcI98OcQwdvLA3NOMN4ls2CdHjKtw04eV8NNstbHk
         tL7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594430; x=1798199230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+QqxIB0OI7gulOD6M384DYmYTBGYbxNruBBn0OR8Ig=;
        b=jeUUhiKRUslYID/mnRTXVDd/GjLFkfuV6VYd99gjHm6NjqU6BJRa2zL1cpaxyFpyPa
         O80cuDRqTmENfGCyp3gESRDY9uOfxtzWw7n37Q9ob6Za/IFmikyKGIOzRgR9bVWBr32L
         /ytWLcQhI9KsSfwL02VPiFmaZU38UN/g58DIKI8cefVT3eJ1sLvfFrlTbtz+11vgOBBR
         1BHDBH9zpFi3FOflugGgfemVjFdCU52DvtkLk7080bLRrR+yW3O7jb/rCVAl/Ibphc0o
         nWW3geg5PR2ncheu1m/0eFznLcu6VlYkS/Ap2OWHYqjfvANooderWyxgAP4zH8BiBCoc
         YLlQ==
X-Forwarded-Encrypted: i=1; AL+hErG4HLLOwXGahGzl+lGO3bMly95mES5E5vvf1BhbPHwB2wUjO7qhDSuhS7pSKTsrjXsBV3+D2Jwt2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFyPRWj/PV8RPd2pen+iNUFYm3tMvSV67E/JQ4g9RaL74T5GwRD
	h9z+IbKcP0e5xrrUICJ0ZUhv6tsPeyzsqkYemX7yRS2CsPzbD1fSxmiy
X-Gm-Gg: AZFdTZdIIcVJBeUICWcxKwHOYPET9GW6eDT1gyjIqV/AUE1gGflKCBvgCW9UoIiOmxj
	QlgVGemGxZFfGxwnVzbo4uK+/2ZXYC8wzHa/W1Tgq/efME1utc/pboE6FkdP427qSiZXCIYYNYp
	Lazrxf2RvE3nMR2KOJWxxHwDm83joccehCFBIqK3zqEw8+MgSwsMBhfaMsUFsTI2VgFvSvXN/eb
	RTHgSKSvqLWBx5qxGTFp2YRfbXy/j5CSdhR8vYwoO7NBkOhAjOZ5u45nHuUAkhp489mE+9jBiBP
	yWQuywStG1MtEaGDdqZ3whRqk5oGPStmLf8H2YI5tvabuuvubD0qvVsYAOMbgZGVblR5aHUOQVc
	QvQGGr+qmLoQsd3o3EBBJ26XNxjS6bhR0gn0z5/8OOjsJpJuCI30p7UrI7rpLFWjx5WpS57V6Cr
	ROXcu5wshl0MA3Dvd1kKmby83sHrjqLLthxD+3ayPwpj0j4Kpyuk7aNvllvamcE+fAW/eDevOoW
	I78Vm/bLCkBf9C58MFuzd7nJmHePOXYxwkt5Ux9v9DMOW+JRVco3k/I70G6o9wgdCVT100XbCWS
	YTnfIcIeYQbK3MrsMQtObVLM7IjnyodWluDvigtFdZJNS30qnBt2DTAO
X-Received: by 2002:a05:690e:d4f:b0:67c:332f:3fdc with SMTP id 956f58d0204a3-680cf9128damr677882d50.82.1797594429856;
        Fri, 18 Dec 2026 03:47:09 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6809503af35sm4401531d50.0.2026.12.18.03.47.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:47:09 -0800 (PST)
Message-ID: <8bb6c695-51b1-4c5c-8228-ccf35a709a1f@gmail.com>
Date: Fri, 18 Dec 2026 06:47:08 -0500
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
Subject: Re: [PATCH v10 07/11] nvme-keyring: add 'dhchap' key type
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
 <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-7-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> Add a 'dhchap' keytype to store DH-HMAC-CHAP secret keys.
> Keys are stored with a 'user-type' compatible payload, such
> that one can use 'user_read()' to access the raw contents
> and the 'read()' callback to get the base64-encoded key
> data in the DH-HMAC-CHAP secret representation.
> 
> With the upcoming keystore rework each key will hold a
> reference on the associated keytype, so we cannot have the
> keyring and the keytype definitions in the same file.
> So implement keytype 'dhchap' in a separate module to avoid
> circular dependencies.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  MAINTAINERS                          |   1 +
>  drivers/nvme/common/Kconfig          |   6 +
>  drivers/nvme/common/Makefile         |   2 +
>  drivers/nvme/common/keytype-dhchap.c | 245 +++++++++++++++++++++++++++++++++++
>  4 files changed, 254 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 5a329c4d10c4247f24542b468d6411d976486515..987250c5f07cbe8b52f115a3ef5f7d500690a0e1 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
>  M:	Hannes Reinecke <hare@suse.de>
>  L:	linux-nvme@lists.infradead.org
>  S:	Supported
> +F:	drivers/nvme/common/keytype-dhchap.c
>  F:	drivers/nvme/common/keytype-psk.c
>  F:	drivers/nvme/host/auth.c
>  F:	drivers/nvme/target/auth.c
> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index 069d996ff7491a11a8763842610d4c968eb6d1a6..8317e7185b9ee4305c984acfe9c9bac13b192191 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -9,6 +9,12 @@ config NVME_KEYTYPE_PSK
>         tristate
>         select KEYS
>  
> +config NVME_KEYTYPE_DHCHAP
> +       tristate
> +       select KEYS
> +       select CRC32
> +       select NVME_KEYRING
> +
>  config NVME_AUTH
>  	tristate
>  	select CRYPTO
> diff --git a/drivers/nvme/common/Makefile b/drivers/nvme/common/Makefile
> index 60369d25a217032492169f5a1eff0be45baca7a3..2b8e94fb5bc23484ea9f14573a8371b10e9d0f88 100644
> --- a/drivers/nvme/common/Makefile
> +++ b/drivers/nvme/common/Makefile
> @@ -4,10 +4,12 @@ ccflags-y			+= -I$(src)
>  
>  obj-$(CONFIG_NVME_AUTH)		+= nvme-auth.o
>  obj-$(CONFIG_NVME_KEYTYPE_PSK)	+= nvme-keytype-psk.o
> +obj-$(CONFIG_NVME_KEYTYPE_DHCHAP) += nvme-keytype-dhchap.o
>  obj-$(CONFIG_NVME_KEYRING)	+= nvme-keyring.o
>  
>  nvme-auth-y			+= auth.o
>  nvme-keytype-psk-y		+= keytype-psk.o
> +nvme-keytype-dhchap-y		+= keytype-dhchap.o
>  nvme-keyring-y			+= keyring.o
>  
>  obj-$(CONFIG_NVME_AUTH_KUNIT_TEST) += tests/auth_kunit.o
> diff --git a/drivers/nvme/common/keytype-dhchap.c b/drivers/nvme/common/keytype-dhchap.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..d282d327091a93f8acfefc091d850563b47668c5
> --- /dev/null
> +++ b/drivers/nvme/common/keytype-dhchap.c
> @@ -0,0 +1,245 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
> + */
> +
> +#include <linux/module.h>
> +#include <linux/crc32.h>
> +#include <linux/base64.h>
> +#include <linux/unaligned.h>
> +#include <linux/seq_file.h>
> +#include <linux/key-type.h>
> +#include <keys/user-type.h>
> +#include <linux/nvme.h>
> +#include <linux/nvme-tcp.h>
> +#include <linux/nvme-keyring.h>
> +
> +/**
> + * nvme_dhchap_psk_preparse - prepare DH-HMAC-CHAP key data
> + * @prep: preparsed payload of the key data
> + *
> + * Decode the DH-HMAC-CHAP key data passed in @prep and
> + * store the resulting binary data. The binary data includes
> + * space for the CRC, the version, and the hmac identifier,
> + * but the data length is just the key data without the CRC.
> + * This allows the user to read the key data via the
> + * 'user_read()' function. The additional 'version' ahd 'hmac'
> + * data is used in the ->read() callback to generate the
> + * base64 encoded key.
> + */
> +static int nvme_dhchap_psk_preparse(struct key_preparsed_payload *prep)
> +{
> +	struct user_key_payload *upayload;
> +	size_t datalen = prep->datalen;
> +	int ret = -EINVAL, offset = 0;
> +	char *data, *p;
> +	u32 crc;
> +	u8 version = 1, hmac;
> +
> +	/* Limit the maximum size of a key to 1k to avoid overflow */
> +	if (!prep->data || prep->datalen < 10 || prep->datalen > 1024) {
> +		pr_debug("%s: Invalid key data length %zu\n",
> +			 __func__, prep->datalen);
> +		goto out_err;
> +	}
> +	data = kzalloc(prep->datalen + 1, GFP_KERNEL);
> +	if (!data) {
> +		ret = -ENOMEM;
> +		goto out_err;
> +	}
> +	memcpy(data, prep->data, prep->datalen);
> +	if (sscanf(data, "DHHC-1:%02hhu:%n", &hmac, &offset) != 1) {
> +		pr_debug("%s: invalid key header\n", __func__);
> +		goto out_free_data;
> +	}
> +
> +	if (hmac > 3) {
> +		pr_debug("%s: invalid hash id %d\n", __func__, hmac);
> +		goto out_free_data;
> +	}
> +
> +	/* skip header and final ':' character */
> +	if (offset > prep->datalen) {
> +		pr_debug("%s: invalid key data\n", __func__);
> +		goto out_free_data;
> +	}
> +	datalen = prep->datalen - offset;
> +	p = memchr(data + offset, ':', datalen);
> +	if (p) {
> +		*p = '\0';
> +		datalen = strlen(data);
> +		datalen -= offset;
> +	}
> +
> +	/*
> +	 * payload is < key | version | hmac >
> +	 * base64 decode will always return less data
> +	 * than the encoded data, so allocating the size
> +	 * of the encoded data will be large enough.
> +	 */
> +	upayload = kzalloc(sizeof(*upayload) + datalen, GFP_KERNEL);
> +	if (!upayload) {
> +		ret = -ENOMEM;
> +		goto out_free_data;
> +	}
> +
> +	/* decode the data */
> +	prep->payload.data[0] = upayload;
> +	ret = base64_decode(data + offset, datalen, upayload->data,
> +			    true, BASE64_STD);
> +	if (ret < 0) {
> +		pr_debug("%s: Failed to decode key\n", __func__);
> +		ret = -EINVAL;
> +		goto out_free_payload;
> +	}
> +	if (ret != 36 && ret != 52 && ret != 68) {
> +		pr_debug("%s: invalid decoded key size '%d'\n",
> +			 __func__, ret);
> +		ret = -EINVAL;
> +		goto out_free_payload;
> +	}
> +	ret -= 4;
> +	crc = ~crc32(~0, upayload->data, ret);
> +	if (get_unaligned_le32(upayload->data + ret) != crc) {
> +		/* CRC mismatch */
> +		pr_debug("%s: CRC mismatch for key\n", __func__);
> +		ret = -EKEYREJECTED;
> +		goto out_free_payload;
> +	}
> +	/* append version and hmac to the payload */
> +	upayload->data[ret + 4] = version;
> +	upayload->data[ret + 5] = hmac;
> +	upayload->datalen = ret;
> +	prep->quotalen = ret + 6;
> +	prep->datalen = ret + 6;
> +	kfree_sensitive(data);
> +	return 0;
> +out_free_payload:
> +	kfree_sensitive(upayload);
> +out_free_data:
> +	kfree_sensitive(data);
> +out_err:
> +	prep->payload.data[0] = NULL;
> +	prep->quotalen = 0;
> +	return ret;
> +}
> +
> +/**
> + * nvme_dhchap_encoded_key_size - Size of the base64-encoded key
> + * @size: size of the decoded key
> + *
> + * Returns the expected size of the key after base64 encoding
> + * including 4 bytes of CRC.
> + */
> +static inline int nvme_dhchap_encoded_key_size(int size)
> +{
> +	int keylen = -EINVAL;
> +
> +	switch (size) {
> +	case 32:
> +		keylen = 48;
> +		break;
> +	case 48:
> +		keylen = 72;
> +		break;
> +	case 64:
> +		keylen = 92;
> +		break;
> +	default:
> +		break;
> +	}
> +	return keylen;
> +}
> +
> +/**
> + * nvme_dhchap_psk_read - read callback for dhchap key types
> + * @key: key to read from
> + * @buffer: buffer for the key contents
> + * @buflen: length of @buffer
> + *
> + * Formats the DH-HMAC-CHAP key in base64-encoded form as
> + * defined in the NVM Express TCP Transport Specification Rev 1.1,
> + * Section 3.6.1.5 'PSK Interchange Format'. The payload of @key
> + * is assumed to be of 'struct user_key_payload', with the data
> + * consisting of the key data of length 'upayload->datalen', followed
> + * by four bytes of CRC, one byte version, and one byte hmac fields.
> + */
> +static long nvme_dhchap_psk_read(const struct key *key,
> +				 char *buffer, size_t buflen)
> +{
> +	const struct user_key_payload *upayload;
> +	size_t datalen, keylen;
> +	u8 version, hmac;
> +	long ret;
> +
> +	upayload = user_key_payload_locked(key);
> +	/*
> +	 * Expected output string length:
> +	 * strlen("DHHC-") +
> +	 * version (= 1) +
> +	 * ':' (= 1) +
> +	 * hmac (= 2) +
> +	 * ':' (= 1) +
> +	 * encoded base64 key length +
> +	 * ':' (= 1)
> +	 */
> +	ret = nvme_dhchap_encoded_key_size(upayload->datalen);
> +	if (ret < 0)
> +		return ret;
> +	keylen = ret + 11;
> +	if (!buffer || !buflen)
> +		return keylen;
> +	else if (buflen < keylen)
> +		return keylen;
> +
> +	memset(buffer, 0, buflen);
> +	version = upayload->data[upayload->datalen + 4];
> +	hmac = upayload->data[upayload->datalen + 5];
> +	ret = sprintf(buffer, "DHHC-%01hhu:%02hhu:", version, hmac);
> +	if (ret < 0)
> +		return -ENOKEY;
> +	/* Include the trailing CRC */
> +	datalen = upayload->datalen + 4;
> +	ret += base64_encode(upayload->data, datalen, buffer + ret,
> +			     true, BASE64_STD);
> +	buffer[ret] = ':';
> +	ret++;
> +	return ret;
> +}
> +
> +static void nvme_dhchap_psk_free_payload_rcu(struct rcu_head *head)
> +{
> +	struct user_key_payload *payload;
> +
> +	payload = container_of(head, struct user_key_payload, rcu);
> +	kfree_sensitive(payload);
> +}
> +
> +static struct key_type nvme_dhchap_psk_key_type = {
> +	.name           = "dhchap",
> +	.preparse       = nvme_dhchap_psk_preparse,
> +	.free_preparse  = user_free_preparse,
> +	.instantiate    = generic_key_instantiate,
> +	.update         = user_update,
> +	.revoke         = user_revoke,
> +	.destroy        = user_destroy,
> +	.describe       = user_describe,
> +	.read           = nvme_dhchap_psk_read,
> +};
> +
> +static int __init nvme_keytype_dhchap_init(void)
> +{
> +	return register_key_type(&nvme_dhchap_psk_key_type);
> +}
> +
> +static void __exit nvme_keytype_dhchap_exit(void)
> +{
> +	unregister_key_type(&nvme_dhchap_psk_key_type);
> +	rcu_barrier();
> +}
> +
> +MODULE_LICENSE("GPL");
> +MODULE_AUTHOR("Hannes Reinecke <hare@suse.de>");
> +MODULE_DESCRIPTION("NVMe DH-HMAC-CAP keytype implementation");
> +module_init(nvme_keytype_dhchap_init);
> +module_exit(nvme_keytype_dhchap_exit);
> 

